From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jet-pilot: init at 1.31.0
Date: Sat, 14 Dec 2024 13:43:39 +0000
Message-ID: <334500.rc1885068524@nixpkgs.nixlore.dev>
In-Reply-To: <334500.patch.6c72a4ac12dd@nixpkgs.nixlore.dev>
References: <334500@nixpkgs.nixlore.dev> <334500.patch.6c72a4ac12dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334500#discussion_r1885068524
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jet-pilot/package.nix b/pkgs/by-name/je/jet-pilot/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +appimageTools.wrapType2 rec {
> +  pname = "jet-pilot";
> +  version = "1.28.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/unxsist/jet-pilot/releases/download/v${version}/jet-pilot_${version}_amd64.AppImage";
> +    hash = "sha256-G8HsSyxZUkdOR3tW5E1/yKo3ZJ6CKTnv2RzT+fnENA0=";

```suggestion
  version = "1.31.0";

  src = fetchurl {
    url = "https://github.com/unxsist/jet-pilot/releases/download/v${version}/jet-pilot_${version}_amd64.AppImage";
    hash = "sha256-jhy8BfCZ0Z4T3lGrxTmSGw+fSDVzTIuvyJftpwMcYo0=";
```
1.31 was released since my last review.
I will merge after you apply the update :)
