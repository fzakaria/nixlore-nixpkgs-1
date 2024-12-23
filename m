From: "tarantoj" <tarantoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigquery-emulator: init at 0.6.6
Date: Mon, 23 Dec 2024 11:53:47 +0000
Message-ID: <366144.rc1895666883@nixpkgs.nixlore.dev>
In-Reply-To: <366144.rc1895171897@nixpkgs.nixlore.dev>
References: <366144@nixpkgs.nixlore.dev> <366144.rc1895171897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366144#discussion_r1895666883
X-GitHub-Login: tarantoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bigquery-emulator/package.nix b/pkgs/by-name/bi/bigquery-emulator/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  {
> +    stdenv = pkgs.clangStdenv;
> +  }
> +  {
> +    name = pname;
> +    src = fetchFromGitHub {
> +      owner = "goccy";
> +      repo = pname;

https://github.com/NixOS/nixpkgs/pull/367622
