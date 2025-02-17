From: "ZMon3y" <ZMon3y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopro-tool: init at 0-unstable-2024-04-18
Date: Mon, 17 Feb 2025 14:52:31 +0000
Message-ID: <382151.rc1958367961@nixpkgs.nixlore.dev>
In-Reply-To: <382151.rc1956785546@nixpkgs.nixlore.dev>
References: <382151@nixpkgs.nixlore.dev> <382151.rc1956785546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382151#discussion_r1958367961
X-GitHub-Login: ZMon3y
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

I took this out. Where should I let people know they need the firewall port open, the v4l2loopback module etc?
