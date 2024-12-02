From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nb: 7.14.4 -> 7.14.6
Date: Mon, 02 Dec 2024 08:22:43 +0000
Message-ID: <356336.rc1865416515@nixpkgs.nixlore.dev>
In-Reply-To: <356336.patch.463a8461b544@nixpkgs.nixlore.dev>
References: <356336@nixpkgs.nixlore.dev> <356336.patch.463a8461b544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356336#discussion_r1865416515
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nb/package.nix b/pkgs/by-name/nb/nb/package.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "7.14.6";
>  
>    src = fetchFromGitHub {
>      owner = "xwmx";
>      repo = "nb";
>      rev = version;
> -    sha256 = "sha256-YqqZZnin+aybAZ2dqaxdOrVZ7dLWwnjh2iL77orqHtE=";
> +    sha256 = "sha256-VcYE1luwNtdrOmjTDKkIAX9rmcbFyCBtnib+c9FyJuA=";

```suggestion
    hash = "sha256-VcYE1luwNtdrOmjTDKkIAX9rmcbFyCBtnib+c9FyJuA=";
```

`hash` is preferred


https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub
