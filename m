From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Tue, 13 Aug 2024 12:39:11 +0000
Message-ID: <334286.rc1715223814@nixpkgs.nixlore.dev>
In-Reply-To: <334286.rc1715083390@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev> <334286.rc1715083390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#discussion_r1715223814
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/40.nix b/pkgs/development/python-modules/cryptography/40.nix
> @@ -0,0 +1,119 @@
> [...]
> +      Our goal is for it to be your "cryptographic standard library". It
> +      supports Python 2.7, Python 3.5+, and PyPy 5.4+.
> +    '';
> +    homepage = "https://github.com/pyca/cryptography";
> +    changelog = "https://cryptography.io/en/latest/changelog/#v"
> +      + replaceStrings [ "." ] [ "-" ] version;
> +    license = with licenses; [ asl20 bsd3 psfl ];
> +    maintainers = with maintainers; [ SuperSandro2000 ];

Sorry, that was part of just the git checkout. Fixed!
