From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk-rs: 0.5.1 -> 0.5.2
Date: Tue, 19 Nov 2024 02:49:56 +0000
Message-ID: <356353.rc1847565756@nixpkgs.nixlore.dev>
In-Reply-To: <356353.patch.9e335902fb3e@nixpkgs.nixlore.dev>
References: <356353@nixpkgs.nixlore.dev> <356353.patch.9e335902fb3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356353#discussion_r1847565756
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
> @@ -11,29 +11,22 @@
> [...]
>    pname = "gurk-rs";
> -  version = "0.5.1";
> +  version = "0.5.2";
>  
>    src = fetchFromGitHub {
>      owner = "boxdot";
>      repo = pname;
>      rev = "v${version}";

```suggestion
    repo = "gurk-rs";
    rev = "refs/tags/v${version}";
```
