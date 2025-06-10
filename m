From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Tue, 10 Jun 2025 15:40:43 +0000
Message-ID: <415035.rc2138239627@nixpkgs.nixlore.dev>
In-Reply-To: <415035.patch.9b1400ac9990@nixpkgs.nixlore.dev>
References: <415035@nixpkgs.nixlore.dev> <415035.patch.9b1400ac9990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415035#discussion_r2138239627
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  meta = {
> +    description = "Frontend of pulseaudio's routing capabilities, mimicking voicemeeter's workflow";
> +    license = lib.licenses.mit;
> +    homepage = "https://github.com/theRealCarneiro/pulsemeeter";
> +    maintainers = with lib.maintainers; [
> +      therobot2105
> +    ];
> +    platforms = lib.platforms.linux;

missing `mainProgram`
