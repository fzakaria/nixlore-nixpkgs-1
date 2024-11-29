From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] megasync: 4.9.1.0 -> 5.6.1.0
Date: Fri, 29 Nov 2024 07:59:09 +0000
Message-ID: <352162.rc1863099563@nixpkgs.nixlore.dev>
In-Reply-To: <352162.patch.b0ad8eafb04b@nixpkgs.nixlore.dev>
References: <352162@nixpkgs.nixlore.dev> <352162.patch.b0ad8eafb04b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352162#discussion_r1863099563
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -1,75 +1,111 @@
> [...]
> -  src = fetchFromGitHub {
> +  src = fetchFromGitHub rec {
>      owner = "meganz";
>      repo = "MEGAsync";
>      rev = "v${version}_Linux";
> -    hash = "sha256-Y1nfY5iP64iSCYwzqxbjZAQNHyj4yVbSudSInm+yJzY=";
> -    fetchSubmodules = true;
> +    hash = "sha256-EjXmx+beYH3J60RidkEbZHFS5ZAOpJKmNC+WCIM84RA=";

```suggestion
    hash = "sha256-+022P3W6JXyEJS0vu++nl/SripVJ7LOjUAoCsu5yXhs=";
```
Are you sure your script below is reproducible?
