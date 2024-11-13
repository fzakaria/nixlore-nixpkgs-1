From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrodjvu: init at 0.13.2
Date: Wed, 13 Nov 2024 12:21:40 +0000
Message-ID: <277773.rc1840170775@nixpkgs.nixlore.dev>
In-Reply-To: <277773.patch.805d7318fe4a@nixpkgs.nixlore.dev>
References: <277773@nixpkgs.nixlore.dev> <277773.patch.805d7318fe4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277773#discussion_r1840170775
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocrodjvu/package.nix b/pkgs/by-name/oc/ocrodjvu/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Wrapper for OCR systems that allows you to perform OCR on DjVu files";
> +    homepage = "https://github.com/FriedrichFroebel/ocrodjvu";
> +    changelog = "https://github.com/FriedrichFroebel/ocrodjvu/blob/${version}/doc/changelog";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ dansbandit ];

```suggestion
    maintainers = with maintainers; [ dansbandit ];
    mainProgram = "ocrodjvu";
```
