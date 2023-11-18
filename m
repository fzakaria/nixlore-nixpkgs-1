From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-audio-idle-inhibit: init at unstable-2023-08-09
Date: Sat, 18 Nov 2023 21:26:05 +0000
Message-ID: <265755.rc1398274002@nixpkgs.nixlore.dev>
In-Reply-To: <265755.patch.9ed632b074a2@nixpkgs.nixlore.dev>
References: <265755@nixpkgs.nixlore.dev> <265755.patch.9ed632b074a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265755#discussion_r1398274002
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +, pkg-config
> +, libpulseaudio
> +, wayland
> +, wayland-protocols
> +}:
> +stdenv.mkDerivation {
> +  pname = "sway-audio-idle-inhibit";
> +  version = "0.1.1-unstable-2023-08-09";

```suggestion
  version = "unstable-2023-08-09";
```
