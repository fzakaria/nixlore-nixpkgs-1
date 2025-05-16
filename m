From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openwebrx: 1.2.2 -> 1.2.82, switch to github.com/luarvique fork
Date: Fri, 16 May 2025 20:07:31 +0000
Message-ID: <401555.rc2093618826@nixpkgs.nixlore.dev>
In-Reply-To: <401555.patch.67d074059d57@nixpkgs.nixlore.dev>
References: <401555@nixpkgs.nixlore.dev> <401555.patch.67d074059d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401555#discussion_r2093618826
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csdreti/package.nix b/pkgs/by-name/cs/csdreti/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/luarvique/csdreti";
> +    description = "A simple DSP library and command-line tool for Software Defined Radio";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.unix;
> +    broken = stdenv.isDarwin;
> +    maintainers = teams.c3d2.members ++ [ maintainers.mafo ];

```suggestion
    maintainers = [ maintainers.mafo ];
    teams = [ teams.c3d2 ];
```
