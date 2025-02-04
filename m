From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-fonts: init at v48.2
Date: Tue, 04 Feb 2025 17:52:18 +0000
Message-ID: <378641.rc1941631234@nixpkgs.nixlore.dev>
In-Reply-To: <378641.patch.42d5c4966534@nixpkgs.nixlore.dev>
References: <378641@nixpkgs.nixlore.dev> <378641.patch.42d5c4966534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378641#discussion_r1941631234
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adwaita-fonts/package.nix b/pkgs/by-name/ad/adwaita-fonts/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "adwaita-fonts";
> +  version = "48.2";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "adwaita-fonts";
> +    rev = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
