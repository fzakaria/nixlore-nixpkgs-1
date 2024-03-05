From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Tue, 05 Mar 2024 20:33:24 +0000
Message-ID: <293058.rc1513469806@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1512969975@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1512969975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1513469806
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "An OpenXR streaming application to a standalone headset";
> +    homepage = "https://github.com/Meumeu/WiVRn/";
> +    changelog = "https://github.com/Meumeu/WiVRn/releases/tag/v${version}";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ passivelemon ];
> +    platforms = [ "x86_64-linux" ];

Not sure about aarch64-linux and I don't have a device to test it on.
