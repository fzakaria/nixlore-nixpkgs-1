From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actual-server: 25.1.0 -> 25.3.1; adapt to git repo restructuring
Date: Wed, 05 Mar 2025 09:26:11 +0000
Message-ID: <386680.rc1981016375@nixpkgs.nixlore.dev>
In-Reply-To: <386680.rc1977330347@nixpkgs.nixlore.dev>
References: <386680@nixpkgs.nixlore.dev> <386680.rc1977330347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386680#discussion_r1981016375
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -77,10 +77,10 @@ let
> [...]
> -        x86_64-linux = "sha256-N31aAAkznncKlygyeH5A3TrnOinXVz7CTQ8/G4QX6hY=";
> -        aarch64-linux = "sha256-j7BFAKXi+TKIlmHBjbx6rwaKuAo6gnOlv6FV8rnlld0=";
> -        aarch64-darwin = "sha256-YpUQYOLJHYxWuE6ToLFkXWEloAau9bLBvdbpNh8jRZQ=";
> -        x86_64-darwin = "sha256-AioO82Y6mK0blSQRhhZZtWmduUcYwyVAewcXEVClJUg=";
> +        x86_64-linux = "sha256-me0v+RuoleOKFRyJ7iyLTKRnV2Cz2Q1MLc/SE2sSSH8=";
> +        aarch64-linux = "sha256-djE2lt/o/7kd7ci2TW3mhjSptD3etChbvtdbiWqp/wo=";
> +        aarch64-darwin = "";
> +        x86_64-darwin = "";

There's probably a nicer way to find them, but in this case you can grab them from the ofborg logs.
