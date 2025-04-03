From: "Rishabh5321" <Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Thu, 03 Apr 2025 11:40:13 +0000
Message-ID: <395656.rc2026821777@nixpkgs.nixlore.dev>
In-Reply-To: <395656.rc2026804025@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.rc2026804025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2026821777
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  meta = {
> +    description = "System control panel utility";
> +    homepage = "https://github.com/quantumvoid0/better-control";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "better-control";

The desktop file in src uses exec as /usr/bin/better-control
