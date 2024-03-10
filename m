From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idb-companion: init at 1.1.8
Date: Sun, 10 Mar 2024 06:29:20 +0000
Message-ID: <290932.rc1518732595@nixpkgs.nixlore.dev>
In-Reply-To: <290932.patch.94e2f842c512@nixpkgs.nixlore.dev>
References: <290932@nixpkgs.nixlore.dev> <290932.patch.94e2f842c512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290932#discussion_r1518732595
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idb-companion/package.nix b/pkgs/by-name/id/idb-companion/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A powerful command line tool for automating iOS simulators and devices";
> +    homepage = "https://github.com/facebook/idb";
> +    license = licenses.mit;
> +    platforms = platforms.darwin;
> +    mainProgram = "idb-companion";

```suggestion
    mainProgram = "idb_companion";
```
