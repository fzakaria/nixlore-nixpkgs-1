From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Wed, 03 Jan 2024 12:55:13 +0000
Message-ID: <271342.rc1440422649@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1430857737@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1430857737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1440422649
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, fetchFromGitLab, kernel, linuxHeaders }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ryzen_smu-${kernel.version}";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitLab {
> +    owner = "mann1x";

> To support [ryzen_monitor_ng](https://github.com/mann1x/ryzen_monitor_ng), `mann1x` forked `ryzen_smu` but hasn't merged the changes. See [here](https://github.com/mann1x/ryzen_monitor_ng#building) and [here](https://gitlab.com/leogx9r/ryzen_smu/-/issues/26#note_1666173169).

I have noticed the same commits with different sha256 in mann1x's repo and leogx9r's repo, such as https://gitlab.com/leogx9r/ryzen_smu/-/commit/e61177d0ddaebfaeca52094b20a2289287a0838b and https://gitlab.com/mann1x/ryzen_smu/-/commit/adaf53c77dc68b99643ab7af729eb9c592cf5e01. Has it already rebased or I  miss something other place.
