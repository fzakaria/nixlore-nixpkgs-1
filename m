From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _86BoxManagerX: init at 1.7.6.0-e
Date: Fri, 01 Nov 2024 15:26:01 +0000
Message-ID: <307611.rc1825954731@nixpkgs.nixlore.dev>
In-Reply-To: <307611.rc1825735417@nixpkgs.nixlore.dev>
References: <307611@nixpkgs.nixlore.dev> <307611.rc1825735417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307611#discussion_r1825954731
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_8/_86BoxManagerX/package.nix b/pkgs/by-name/_8/_86BoxManagerX/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Configuration manager for the 86Box emulator";
> +    homepage = "https://github.com/RetBox/86BoxManagerX";
> +    license = licenses.mit;
> +    mainProgram = "86Manager";
> +    maintainers = with maintainers; [ jchw ];
> +    platforms = platforms.unix;

Ah, good catch. I've since stopped using `with` in future PRs, this one is a bit old.

Thanks for the review. I'll try to clean this up.
