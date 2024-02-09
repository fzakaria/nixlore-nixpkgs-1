From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clifm: 1.16 -> 1.17
Date: Fri, 09 Feb 2024 14:11:55 +0000
Message-ID: <287484.rc1484373790@nixpkgs.nixlore.dev>
In-Reply-To: <287484.patch.ee41311c6fa0@nixpkgs.nixlore.dev>
References: <287484@nixpkgs.nixlore.dev> <287484.patch.ee41311c6fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287484#discussion_r1484373790
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/clifm/default.nix b/pkgs/applications/file-managers/clifm/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.17";
>  
>    src = fetchFromGitHub {
>      owner = "leo-arch";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-tjxsJv5w0Rvk2XYisncytcRdZLRnOSDJmNJN4kkzr7U=";
> +    sha256 = "sha256-plJ2iKloRGtBSa1upSo675bMj6qczR6TQ043UQboxQE=";

```suggestion
    hash = "sha256-plJ2iKloRGtBSa1upSo675bMj6qczR6TQ043UQboxQE=";
```
