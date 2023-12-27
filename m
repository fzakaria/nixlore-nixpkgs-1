From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Wed, 27 Dec 2023 14:53:09 +0000
Message-ID: <271342.rc1437089546@nixpkgs.nixlore.dev>
In-Reply-To: <271342.patch.cc0f05649269@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.patch.cc0f05649269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1437089546
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  smu_src = fetchFromGitLab {
> +    owner = "mann1x";
> +    repo = "ryzen_smu";
> +    rev = "adaf53c77dc68b99643ab7af729eb9c592cf5e01";
> +    hash = "sha256-OQyPqNL8Cd7XQfY8YiOVYqOG7RIu5l+wJoK2FDBg5eg=";
> +  };
> +
> +  monitor-cpu = stdenv.mkDerivation (finalAttrs: {

don' forget to patch `monitor_cpu` .

https://gitlab.com/leogx9r/ryzen_smu/-/merge_requests/12#note_1700621578
