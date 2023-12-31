From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsclient-commands: init at unstable-2023-09-22
Date: Sun, 31 Dec 2023 14:06:19 +0000
Message-ID: <276376.rc1438889039@nixpkgs.nixlore.dev>
In-Reply-To: <276376.patch.34d44e4c8fe4@nixpkgs.nixlore.dev>
References: <276376@nixpkgs.nixlore.dev> <276376.patch.34d44e4c8fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276376#discussion_r1438889039
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emacsclient-commands/package.nix b/pkgs/by-name/em/emacsclient-commands/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildPhase = ''
> +DESTDIR=$out/ make install
> +'';
> +
> +  meta = with lib; {
> +    description = "a collection of small shell utilities that connect to a local Emacs server";
> +    homepage = "https://github.com/szermatt/emacsclient-commands";
> +    license = licenses.mit;

```suggestion
    license = licenses.gpl2Only;
```
I don't know where you got the mit information from but the repo says gpl2
https://github.com/szermatt/emacsclient-commands/blob/master/license
