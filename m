From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hypridle: init at 0.1.0, hyprlang: 0.3.2 -> 0.4.0
Date: Sun, 18 Feb 2024 04:46:20 +0000
Message-ID: <289630.rc1493583283@nixpkgs.nixlore.dev>
In-Reply-To: <289630.patch.1a20d3660fa2@nixpkgs.nixlore.dev>
References: <289630@nixpkgs.nixlore.dev> <289630.patch.1a20d3660fa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289630#discussion_r1493583283
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypridle/package.nix b/pkgs/by-name/hy/hypridle/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "hypridle";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hyprwm";
> +    repo = "hypridle";
> +    rev = "${version}";
> +    hash = "sha256-4kjvs2dEj4mwGgF5zzaaOmRAUEL+bAMYggbrZ5mlDoo=";

```suggestion
    hash = "sha256-4kjvs2dEj4mwGgF5zzaaOmRAUEL+bAMYggbrZ5mlDoo=";
    hash = "sha256-0x5R6v82nKBualYf+TxAduMsvG80EZAl7gofTIYtpf4=";
```
