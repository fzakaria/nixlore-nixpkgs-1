From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rs-git-fsmonitor: 0.1.3 (deleted) -> 0.2.0
Date: Mon, 03 Feb 2025 17:12:39 +0000
Message-ID: <379131.rc1939748423@nixpkgs.nixlore.dev>
In-Reply-To: <379131.rc1939741350@nixpkgs.nixlore.dev>
References: <379131@nixpkgs.nixlore.dev> <379131.rc1939741350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379131#discussion_r1939748423
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rs-git-fsmonitor/package.nix b/pkgs/by-name/rs/rs-git-fsmonitor/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    wrapProgram $out/bin/rs-git-fsmonitor --prefix PATH ":" "${lib.makeBinPath [ watchman ]}" ;
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fast git core.fsmonitor hook written in Rust";
> +    homepage = "https://github.com/jgavris/rs-git-fsmonitor";
> +    license = licenses.mit;
> +    maintainers = [ ];

See [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md).  You should add yourself to the maintainer list in one commit, then add the package in a second commit.
