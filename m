From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] airwin2rack: init at 2.13.0
Date: Sat, 25 Jan 2025 13:17:15 +0000
Message-ID: <371759.rc1929541243@nixpkgs.nixlore.dev>
In-Reply-To: <371759.patch.3522a939572a@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev> <371759.patch.3522a939572a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759#discussion_r1929541243
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +stdenv.mkDerivation {
> +  inherit pname;
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "baconpaul";
> +    repo = "airwin2rack";
> +    rev = "db56d13f853831ab94a5e1713282e4e518f50d5c";

```suggestion
    tag = "DAWPlugin";
```

It makes what's going on clearer, and avoids issues where `fetchgit` can't find a commit by hash.
