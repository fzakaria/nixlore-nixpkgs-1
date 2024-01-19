From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraph: init at 0.1.8
Date: Fri, 19 Jan 2024 21:44:21 +0000
Message-ID: <282069.rc1459830163@nixpkgs.nixlore.dev>
In-Reply-To: <282069.rc1459573089@nixpkgs.nixlore.dev>
References: <282069@nixpkgs.nixlore.dev> <282069.rc1459573089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282069#discussion_r1459830163
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegraph/package.nix b/pkgs/by-name/te/telegraph/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    homepage = "https://github.com/fkinoshita/Telegraph";
> +    changelog = "https://github.com/fkinoshita/Telegraph/releases/v${version}";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ michaelgrahamevans ];
> +    mainProgram = "telegraph";
> +    platforms = platforms.linux;
> +  };
> +}

I did not know about the finalAttrs pattern until now, thanks! :)
