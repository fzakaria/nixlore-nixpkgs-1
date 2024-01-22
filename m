From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gambit-project: init at 16.1.1
Date: Mon, 22 Jan 2024 02:52:28 +0000
Message-ID: <282756.rc1461301426@nixpkgs.nixlore.dev>
In-Reply-To: <282756.patch.c49cfc7bee7d@nixpkgs.nixlore.dev>
References: <282756@nixpkgs.nixlore.dev> <282756.patch.c49cfc7bee7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282756#discussion_r1461301426
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gambit-project/package.nix b/pkgs/by-name/ga/gambit-project/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = [ wxGTK31 ];
> +
> +  meta = with lib; {
> +    description = "An open-source collection of tools for doing computation in game theory";
> +    homepage = "http://www.gambit-project.org";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ t4ccer ];
> +    platforms = platforms.linux ++ platforms.darwin ++ platforms.windows;

```suggestion
    platforms = platforms.unix ++ platforms.windows;
```
