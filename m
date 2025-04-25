From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apksigner: 34.0.5-unstable-2024-03-06 -> 35.0.6-unstable-2024-11-15
Date: Fri, 25 Apr 2025 10:29:26 +0000
Message-ID: <401142.rc2059985925@nixpkgs.nixlore.dev>
In-Reply-To: <401142.patch.24c8842a24aa@nixpkgs.nixlore.dev>
References: <401142@nixpkgs.nixlore.dev> <401142.patch.24c8842a24aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401142#discussion_r2059985925
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apksigner/package.nix b/pkgs/by-name/ap/apksigner/package.nix
> @@ -56,18 +37,37 @@ stdenv.mkDerivation rec {
> [...]
> -    maintainers = with maintainers; [ linsui ] ++ lib.teams.android.members;
> +    maintainers =
> +      with maintainers;
> +      [
> +        linsui
> +        fliegendewurst
> +      ]
> +      ++ lib.teams.android.members;

Use the new teams attribute here.
