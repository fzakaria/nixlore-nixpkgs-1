From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wush: init at 0.1.2
Date: Sat, 31 Aug 2024 19:13:01 +0000
Message-ID: <338382.rc1739907594@nixpkgs.nixlore.dev>
In-Reply-To: <338382.rc1739743230@nixpkgs.nixlore.dev>
References: <338382@nixpkgs.nixlore.dev> <338382.rc1739743230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338382#discussion_r1739907594
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wush/package.nix b/pkgs/by-name/wu/wush/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/coder/wush";
> +    description = "CLI P2P file transfer tool over wireguard";
> +    changelog = "https://github.com/coder/wush/releases/tag/v${version}";
> +    license = licenses.cc0;
> +    mainProgram = "wush";
> +    maintainers = with maintainers; [ abbe ];

https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L386

He's interested in maintaining it.
