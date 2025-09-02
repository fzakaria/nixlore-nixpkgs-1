From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-gnome-theme: init at 131
Date: Tue, 02 Sep 2025 18:28:35 +0000
Message-ID: <347611.rc2316850234@nixpkgs.nixlore.dev>
In-Reply-To: <347611.patch.7faa09d64de1@nixpkgs.nixlore.dev>
References: <347611@nixpkgs.nixlore.dev> <347611.patch.7faa09d64de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347611#discussion_r2316850234
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefox-gnome-theme/package.nix b/pkgs/by-name/fi/firefox-gnome-theme/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  meta = {
> +    description = "GNOME theme for Firefox";
> +    longDescription = ''
> +      A GNOME theme for Firefox.
> +      This theme follows latest GNOME Adwaita style.
> +    '';
> +    homepage = "https://github.com/rafaelmardojai/firefox-gnome-theme";
> +    downloadPage = "https://github.com/rafaelmardojai/firefox-gnome-theme/releases";

```suggestion
    downloadPage = "https://github.com/rafaelmardojai/firefox-gnome-theme/releases/tag/v${finalAttrs.version}";
```
