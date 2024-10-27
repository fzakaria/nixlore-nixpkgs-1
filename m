From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshified: init at 1.2.1
Date: Sun, 27 Oct 2024 04:39:51 +0000
Message-ID: <351532.rc1817980224@nixpkgs.nixlore.dev>
In-Reply-To: <351532.patch.af9e3bb5abf3@nixpkgs.nixlore.dev>
References: <351532@nixpkgs.nixlore.dev> <351532.patch.af9e3bb5abf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351532#discussion_r1817980224
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshified/package.nix b/pkgs/by-name/ss/sshified/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "sshified";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "hoffie";
> +    repo = pname;

nit: may not be necessary but
```suggestion
    repo = "sshified";
```
