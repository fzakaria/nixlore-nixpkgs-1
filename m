From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fennel-ls: init at 0.1.0
Date: Sun, 21 Jan 2024 14:09:08 +0000
Message-ID: <281653.rc1460904190@nixpkgs.nixlore.dev>
In-Reply-To: <281653.patch.8c746b5ba9de@nixpkgs.nixlore.dev>
References: <281653@nixpkgs.nixlore.dev> <281653.patch.8c746b5ba9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281653#discussion_r1460904190
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fennel-ls/package.nix b/pkgs/by-name/fe/fennel-ls/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "A language server for intelligent editing of the Fennel Programming Language";
> +    homepage = "https://git.sr.ht/~xerool/fennel-ls/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ yisraeldov ];

You'll have to add yourself to the maintainers list in `maintainers/maintainer-list.nix`
