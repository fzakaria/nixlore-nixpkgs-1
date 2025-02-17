From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopro-tool: init at 0-unstable-2024-04-18
Date: Mon, 17 Feb 2025 14:54:01 +0000
Message-ID: <382151.rc1958370389@nixpkgs.nixlore.dev>
In-Reply-To: <382151.rc1956785546@nixpkgs.nixlore.dev>
References: <382151@nixpkgs.nixlore.dev> <382151.rc1956785546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382151#discussion_r1958370389
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/gopro-tool/default.nix b/pkgs/tools/video/gopro-tool/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +   ```
> +
> +4. **Start the GoPro webcam stream**:
> +   ```sh
> +   gopro-tool start device
> +   ```
> +
> +EOF

They should read the documentation from the package's website.
