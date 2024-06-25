From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder-gtk: 3.2.5 -> 3.7.6
Date: Tue, 25 Jun 2024 15:35:49 +0000
Message-ID: <318137.rc1653058644@nixpkgs.nixlore.dev>
In-Reply-To: <318137.rc1651532537@nixpkgs.nixlore.dev>
References: <318137@nixpkgs.nixlore.dev> <318137.rc1651532537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318137#discussion_r1653058644
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
> @@ -13,11 +13,11 @@
> [...]
>    pname = "gpu-screen-recorder-gtk";
> -  version = "3.2.5";
> +  version = "3.7.6";
>  
>    src = fetchurl {
> -    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.r175.cfd18af.tar.gz";
> -    hash = "sha256-HhZe22Hm9yGoy5WoyuP2+Wj8E3nMs4uf96mzmP6CMqU=";
> +    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.r277.cd777c1.tar.gz";

> Works for me. ![image](https://private-user-images.githubusercontent.com/50095635/342782821-6746b158-0a3c-4a5d-b614-4d1139fe81c3.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTkzMjk3NjUsIm5iZiI6MTcxOTMyOTQ2NSwicGF0aCI6Ii81MDA5NTYzNS8zNDI3ODI4MjEtNjc0NmIxNTgtMGEzYy00YTVkLWI2MTQtNGQxMTM5ZmU4MWMzLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA2MjUlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwNjI1VDE1MzEwNVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTdjMWJmYzE2ZWRiYTY5YTcwN2FiYTk0MDIwY2ViNWExZWVhZjQ5MGNlYjAyNDAxNzc3ZmQ0NjJmZDBjMmZlOWImWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.MIaGNB2Aet4gos85_3EjiGuN07IQcwBhKIlSGUmv4Ns)

Oh, I see... My bad, I'll fetchgit than
