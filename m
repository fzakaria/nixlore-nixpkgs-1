From: "jomccr" <jomccr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package dbt w/ dbt-snowflake adapter fails to build.
Date: Sat, 28 Oct 2023 16:06:05 +0000
Message-ID: <263987.c1783858552@nixpkgs.nixlore.dev>
In-Reply-To: <263987@nixpkgs.nixlore.dev>
References: <263987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263987#issuecomment-1783858552
X-GitHub-Login: jomccr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Below is the Dockerfile I'm using to set up the environment where I run these commands.
```Dockerfile
FROM nixos/nix
RUN nix-channel --update
RUN nix-build -A hello '<nixpkgs>'
```
I'm building and running with the following command
```zsh
 docker build -t testnix -f ./Dockerfile . && docker run -it testnix
```
