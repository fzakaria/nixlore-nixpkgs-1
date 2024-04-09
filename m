From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 4.9.3 -> 5.0.1
Date: Tue, 09 Apr 2024 07:59:16 +0000
Message-ID: <301553.rc1557156369@nixpkgs.nixlore.dev>
In-Reply-To: <301553.rc1556372089@nixpkgs.nixlore.dev>
References: <301553@nixpkgs.nixlore.dev> <301553.rc1556372089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301553#discussion_r1557156369
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -57,21 +58,31 @@ let
> [...]
>    patches = [
> +    (substituteAll {
> +      src = ./hardcode-paths.patch;
> +      inherit crun;
> +      inherit runc;
> +      inherit gvisor;
> +      inherit youki;
> +      inherit conmon;

OK, done.
