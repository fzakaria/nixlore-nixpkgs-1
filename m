From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-hp-scan-to: init at 1.4.2
Date: Sun, 10 Mar 2024 13:55:13 +0000
Message-ID: <294632.rc1518860653@nixpkgs.nixlore.dev>
In-Reply-To: <294632.rc1518708524@nixpkgs.nixlore.dev>
References: <294632@nixpkgs.nixlore.dev> <294632.rc1518708524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294632#discussion_r1518860653
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/node-hp-scan-to/package.nix b/pkgs/by-name/no/node-hp-scan-to/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/manuc66/node-hp-scan-to/releases/tag/${finalAttrs.src.rev}";
> +    description = "Allow to send scan from device to computer for some HP All-in-One Printers";
> +    homepage = "https://github.com/manuc66/node-hp-scan-to";
> +    license = lib.licenses.mit;
> +    mainProgram = "node-hp-scan-to";
> +    maintainers = with lib.maintainers; [ ];

You'll have to make a PR adding yourself to `maintainers/maintainer-list.nix`.
