From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-gnome-theme: init at 131
Date: Tue, 02 Sep 2025 18:26:03 +0000
Message-ID: <347611.rc2316845252@nixpkgs.nixlore.dev>
In-Reply-To: <347611.patch.7faa09d64de1@nixpkgs.nixlore.dev>
References: <347611@nixpkgs.nixlore.dev> <347611.patch.7faa09d64de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347611#discussion_r2316845252
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefox-gnome-theme/package.nix b/pkgs/by-name/fi/firefox-gnome-theme/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation (finalAttr: {
> +  pname = "firefox-gnome-theme";
> +  version = "131";
> +
> +  src = fetchFromGitHub {
> +    owner = "rafaelmardojai";
> +    repo = "firefox-gnome-theme";
> +    rev = "refs/tags/v${finalAttr.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
