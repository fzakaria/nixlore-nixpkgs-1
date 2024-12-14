From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jet-pilot: init at 1.31.0
Date: Sat, 14 Dec 2024 13:42:31 +0000
Message-ID: <334500.rc1885068438@nixpkgs.nixlore.dev>
In-Reply-To: <334500.patch.6c72a4ac12dd@nixpkgs.nixlore.dev>
References: <334500@nixpkgs.nixlore.dev> <334500.patch.6c72a4ac12dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334500#discussion_r1885068438
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jet-pilot/package.nix b/pkgs/by-name/je/jet-pilot/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-G8HsSyxZUkdOR3tW5E1/yKo3ZJ6CKTnv2RzT+fnENA0=";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +
> +  meta = {
> +    description = "Open-source Kubernetes desktop client that focuses on less clutter, speed and good looks";
> +    homepage = "https://jet-pilot.app/";

```suggestion
    homepage = "https://jet-pilot.app/";
    changelog = "https://github.com/unxsist/jet-pilot/releases";
```
