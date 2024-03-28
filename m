From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlang dstep: init at 1.0.4
Date: Thu, 28 Mar 2024 20:59:59 +0000
Message-ID: <299797.c2026106431@nixpkgs.nixlore.dev>
In-Reply-To: <299797@nixpkgs.nixlore.dev>
References: <299797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299797#issuecomment-2026106431
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

technically it should be `lib.getLib clang.cc` not `clang.lib`, in case anyone ever wants to change the outputs of clang (although that is unlikely)
