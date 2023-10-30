From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Mon, 30 Oct 2023 21:46:43 +0000
Message-ID: <264084.c1786098513@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1786098513
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, so looks like ofborg on aarch64-linux timed out, not sure what to do there, apart from retry

as for the failure, the issue seems pretty straight forward, may I nag you one last time @ryneeverett to try `nix-build -A nixosTests.freetube.wayland --pure`

otherwise we'll just wait for ofborg to pass
