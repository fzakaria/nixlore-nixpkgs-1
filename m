From: "jonas-w" <jonas-w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-hp-scan-to: init at 1.4.2
Date: Mon, 11 Mar 2024 09:44:40 +0000
Message-ID: <294632.rc1519419715@nixpkgs.nixlore.dev>
In-Reply-To: <294632.rc1518708524@nixpkgs.nixlore.dev>
References: <294632@nixpkgs.nixlore.dev> <294632.rc1518708524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294632#discussion_r1519419715
X-GitHub-Login: jonas-w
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

@dotlambda FYI my maintainers entry got merged, handle is my GitHub handle
