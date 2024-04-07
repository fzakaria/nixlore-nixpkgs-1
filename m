From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insync-nautilus: init at 3.8.7.50516
Date: Sun, 07 Apr 2024 21:28:41 +0000
Message-ID: <302422.rc1555090010@nixpkgs.nixlore.dev>
In-Reply-To: <302422.patch.02d5d463dcb3@nixpkgs.nixlore.dev>
References: <302422@nixpkgs.nixlore.dev> <302422.patch.02d5d463dcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302422#discussion_r1555090010
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/insync-nautilus/package.nix b/pkgs/by-name/in/insync-nautilus/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  meta = with lib; {
> +    platforms = ["x86_64-linux"];
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ hellwolf ];
> +    homepage = "https://www.insynchq.com";
> +    description = "Sync all your Google Drive & OneDrive accounts to your local filesystem";
> +    longDescription = ''
> +    Sync all your Google Drive & OneDrive accounts to your local filesystem Insync integrates with

```suggestion
    Insync integrates with
```
