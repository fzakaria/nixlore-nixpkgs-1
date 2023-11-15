From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abella: add chen as maintainer
Date: Wed, 15 Nov 2023 00:01:25 +0000
Message-ID: <266947.rc1393460728@nixpkgs.nixlore.dev>
In-Reply-To: <266947.patch.37c0c799be89@nixpkgs.nixlore.dev>
References: <266947@nixpkgs.nixlore.dev> <266947.patch.37c0c799be89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266947#discussion_r1393460728
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3079,6 +3079,12 @@
> [...]
>      name = "Mikhail Chekan";
>    };
> +  chen = {
> +    email = "i@cuichen.cc";
> +    github = "cu1ch3n";
> +    githubId = 80438676;
> +    name = "Chen Cui";
> +  };

```suggestion
  cu1ch3n = {
    email = "i@cuichen.cc";
    github = "cu1ch3n";
    githubId = 80438676;
    name = "Chen Cui";
  };
```
You should use your github username `cu1ch3n` as the handle.
