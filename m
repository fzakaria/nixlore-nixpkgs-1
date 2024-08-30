From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] repak: init at 0.2.2
Date: Fri, 30 Aug 2024 00:43:13 +0000
Message-ID: <338242.rc1737566353@nixpkgs.nixlore.dev>
In-Reply-To: <338242.patch.b3ee3dcf43b0@nixpkgs.nixlore.dev>
References: <338242@nixpkgs.nixlore.dev> <338242.patch.b3ee3dcf43b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338242#discussion_r1737566353
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/repak/package.nix b/pkgs/by-name/re/repak/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-nl05EsR52YFSR9Id3zFynhrBIvaqVwUOdjPlSp19Gcc=";
> +  };
> +
> +  cargoHash = "sha256-4RA3Nv4Wes3etrnZSnHRjJ3ukA6stJXDj3ftaCxGwuY=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
