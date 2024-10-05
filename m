From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-back: init at 0.3.2
Date: Sat, 05 Oct 2024 16:22:04 +0000
Message-ID: <346484.rc1788641158@nixpkgs.nixlore.dev>
In-Reply-To: <346484.patch.26d51f0c3b0d@nixpkgs.nixlore.dev>
References: <346484@nixpkgs.nixlore.dev> <346484.patch.26d51f0c3b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346484#discussion_r1788641158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3-back/package.nix b/pkgs/by-name/i3/i3-back/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  RUSTC_BOOTSTRAP = 1;
> +
> +  cargoHash = "sha256-Ot8f/58bAlpDSB11l14paCx2yjVoAYaHVIXaOzT1z/c=";
> +
> +  passthru.tests.version = testers.testVersion { package = i3-back; };
> +
> +  meta = {
> +    description = "An i3/Sway utility to switch focus to your last focused window.";

```suggestion
    description = "i3/Sway utility to switch focus to your last focused window";
```
