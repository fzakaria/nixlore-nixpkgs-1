From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] zoho-mail: init at 1.6.5
Date: Thu, 06 Mar 2025 16:46:09 +0000
Message-ID: <381390.rc1983716654@nixpkgs.nixlore.dev>
In-Reply-To: <381390.patch.919dbe19f4f3@nixpkgs.nixlore.dev>
References: <381390@nixpkgs.nixlore.dev> <381390.patch.919dbe19f4f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381390#discussion_r1983716654
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Zoho Mail Desktop Lite client";
> +    homepage = "https://www.zoho.com/mail/desktop";
> +    license = licenses.unfree;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ pahofmann ];

Oh, you also need to add yourself to the maintainer list :)

https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix
