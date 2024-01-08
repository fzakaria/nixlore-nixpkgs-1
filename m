From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] med: init at 3.10.1
Date: Mon, 08 Jan 2024 16:15:07 +0000
Message-ID: <279618.rc1444935048@nixpkgs.nixlore.dev>
In-Reply-To: <279618.patch.7b3431e72ffa@nixpkgs.nixlore.dev>
References: <279618@nixpkgs.nixlore.dev> <279618.patch.7b3431e72ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279618#discussion_r1444935048
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/med/package.nix b/pkgs/by-name/me/med/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "GUI game memory scanner and editor";
> +    homepage = "https://github.com/allencch/med";
> +    maintainers = with maintainers; [ zebreus ];
> +    platforms = platforms.linux;
> +    license = licenses.bsd3;

```suggestion
    license = licenses.bsd3;
    mainProgram = "med";
```
