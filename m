From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passExtensions.pass-file: init at 1.0.0
Date: Thu, 19 Oct 2023 12:03:19 +0000
Message-ID: <262046.rc1365399726@nixpkgs.nixlore.dev>
In-Reply-To: <262046.patch.86498a74a769@nixpkgs.nixlore.dev>
References: <262046@nixpkgs.nixlore.dev> <262046.patch.86498a74a769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262046#discussion_r1365399726
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/file.nix b/pkgs/tools/security/pass/extensions/file.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "A pass extension that allows to add files to password-store.";
> +    homepage = "https://github.com/dvogt23/pass-file";
> +    license = licenses.gpl3Plus;
> +    #maintainers = with maintainers; [ taranarmo ];

```suggestion
    maintainers = with maintainers; [ taranarmo ];
```
