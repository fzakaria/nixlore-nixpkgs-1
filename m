From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugdom2: init at 4.0.0
Date: Mon, 08 Jan 2024 13:08:09 +0000
Message-ID: <279599.rc1444607503@nixpkgs.nixlore.dev>
In-Reply-To: <279599.r1809065125@nixpkgs.nixlore.dev>
References: <279599@nixpkgs.nixlore.dev> <279599.r1809065125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279599#discussion_r1444607503
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/bugdom2/default.nix b/pkgs/games/bugdom2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "bugdom2";
> +  version = "4.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jorio";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-+Snw5B5DPhzLPxKu9cThO/CNwoffNkSCLat1h1xRdAM=";

```suggestion
    hash = "sha256-+Snw5B5DPhzLPxKu9cThO/CNwoffNkSCLat1h1xRdAM=";
```
