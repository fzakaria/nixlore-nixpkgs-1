From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mscp: init at 0.2.1
Date: Tue, 24 Sep 2024 03:23:42 +0000
Message-ID: <344034.rc1772505635@nixpkgs.nixlore.dev>
In-Reply-To: <344034.patch.c6dddb460d2a@nixpkgs.nixlore.dev>
References: <344034@nixpkgs.nixlore.dev> <344034.patch.c6dddb460d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344034#discussion_r1772505635
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mscp/package.nix b/pkgs/by-name/ms/mscp/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    zlib
> +  ];
> +
> +  meta = {
> +    description = "Transfer files over multiple SSH (SFTP) connections";
> +    homepage = "https://github.com/upa/mscp";
> +    mainProgram = "mscp";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```

https://github.com/search?q=repo%3Aupa%2Fmscp%20gpl&type=code

`lib.licenses.gpl3` is deprecated.
