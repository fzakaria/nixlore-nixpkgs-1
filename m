From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.filedate: init at 3.0
Date: Tue, 07 May 2024 17:13:18 +0000
Message-ID: <309885.rc1592821957@nixpkgs.nixlore.dev>
In-Reply-To: <309885.rc1592793395@nixpkgs.nixlore.dev>
References: <309885@nixpkgs.nixlore.dev> <309885.rc1592793395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309885#discussion_r1592821957
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filedate/default.nix b/pkgs/development/python-modules/filedate/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "filedate"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Simple, convenient and cross-platform file date changing library.";
> +    homepage = "https://github.com/kubinka0505/filedate";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [thornycrackers];

unnecessary use of `with` is discouraged, you can read about it here https://nix.dev/guides/best-practices.html#with-scopes and here #293767
