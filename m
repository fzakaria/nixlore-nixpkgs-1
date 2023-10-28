From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Sat, 28 Oct 2023 13:34:07 +0000
Message-ID: <263242.rc1375255456@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1375255374@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1375255374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1375255456
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://gitlab.com/zehkira/monophony";
> +    description = "Linux app for streaming music from YouTube";
> +    longDescription = "Monophony is a free and open source Linux app for streaming music from YouTube. It has no ads and does not require an account.";
> +    license = licenses.agpl3Plus;
> +    mainProgram = "monophony";
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ quadradical robert-manchester ];

Okay, sure, I'll remove you.
