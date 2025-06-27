From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnum4: unconditionally disable format hardening
Date: Fri, 27 Jun 2025 11:40:13 +0000
Message-ID: <418934.c3012709692@nixpkgs.nixlore.dev>
In-Reply-To: <418934@nixpkgs.nixlore.dev>
References: <418934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418934#issuecomment-3012709692
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So seems like we still need hardeningDisable for Clang (not necessarily Darwin). Updated.
