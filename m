From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgterm: init at 1.7b2
Date: Sun, 24 Mar 2024 12:27:02 +0000
Message-ID: <298167.rc1536803974@nixpkgs.nixlore.dev>
In-Reply-To: <298167.patch.2ee752e3f777@nixpkgs.nixlore.dev>
References: <298167@nixpkgs.nixlore.dev> <298167.patch.2ee752e3f777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298167#discussion_r1536803974
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgterm/package.nix b/pkgs/by-name/cg/cgterm/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "C/G telnet client for C64 BBS's";
> +    homepage = "https://github.com/MagerValp/CGTerm";
> +    license = lib.licenses.bsd2;

```suggestion
    license = licenses.bsd2;
```
