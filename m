From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: fix patch for darwin
Date: Fri, 16 Feb 2024 14:16:35 +0000
Message-ID: <289254.c1948463398@nixpkgs.nixlore.dev>
In-Reply-To: <289254@nixpkgs.nixlore.dev>
References: <289254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289254#issuecomment-1948463398
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately expat tests in staging are broken on aarch64-darwin too, fix is in libexpat/libexpat#817, not released yet.
