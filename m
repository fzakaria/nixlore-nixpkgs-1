From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose v1 fails to bring up any compose file with podman v5.0
Date: Wed, 08 May 2024 17:40:44 +0000
Message-ID: <306398.c2101085298@nixpkgs.nixlore.dev>
In-Reply-To: <306398@nixpkgs.nixlore.dev>
References: <306398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306398#issuecomment-2101085298
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported upstream: https://github.com/containers/podman/issues/22561

https://github.com/NixOS/nixpkgs/blob/23f69f50f72ae19d7bbc7271abe30d8bc859207f/pkgs/applications/virtualization/podman/hardcode-paths.patch may be the cause of this bug.
