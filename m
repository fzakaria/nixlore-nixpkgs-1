From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sat, 28 Dec 2024 17:45:39 +0000
Message-ID: <368427.rc1898958045@nixpkgs.nixlore.dev>
In-Reply-To: <368427.patch.62f3255cd8da@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.patch.62f3255cd8da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1898958045
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1139,6 +1139,13 @@ lib.mapAttrs mkLicense ({
>      fullName = "Sendmail License";
>    };
>  
> +  sfl = {
> +    fullName = "Source First License 1.1";
> +    url = "https://gitlab.futo.org/videostreaming/grayjay/-/blob/master/LICENSE.md";
> +    free = false;
> +    redistributable = false;

```suggestion
    redistributable = true;
```

> You may distribute the software or provide it to others only if you do so free of charge for non-commercial purposes.
