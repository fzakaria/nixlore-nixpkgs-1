From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mihomo: init
Date: Fri, 01 Mar 2024 17:40:13 +0000
Message-ID: <287966.c1973613798@nixpkgs.nixlore.dev>
In-Reply-To: <287966@nixpkgs.nixlore.dev>
References: <287966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287966#issuecomment-1973613798
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- removed a few unnecessary comments.
- using  `lib.concatStringsSep` instead of `builtins.concatStringsSep `.
- rebased to master to fix merge conflict.
