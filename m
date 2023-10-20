From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] konbucase: init at 4.1.1
Date: Fri, 20 Oct 2023 23:36:11 +0000
Message-ID: <262315.rc1367558769@nixpkgs.nixlore.dev>
In-Reply-To: <262315.rc1367251837@nixpkgs.nixlore.dev>
References: <262315@nixpkgs.nixlore.dev> <262315.rc1367251837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262315#discussion_r1367558769
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/konbucase/package.nix b/pkgs/by-name/ko/konbucase/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ryonakano/konbucase";
> +    description = "A case converting app suitable for coding or typing";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ galaxy ];
> +    platforms = platforms.linux;

OK, I changed it
