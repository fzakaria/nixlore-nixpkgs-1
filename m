From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-task: 3.38.0 -> 3.39.2
Date: Tue, 08 Oct 2024 21:43:14 +0000
Message-ID: <347340.rc1792546375@nixpkgs.nixlore.dev>
In-Reply-To: <347340.patch.0fc21dc5c4fe@nixpkgs.nixlore.dev>
References: <347340@nixpkgs.nixlore.dev> <347340.patch.0fc21dc5c4fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347340#discussion_r1792546375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
> @@ -9,16 +9,16 @@
>  
>  buildGoModule rec {
>    pname = "go-task";
> -  version = "3.38.0";
> +  version = "3.39.2";
>  
>    src = fetchFromGitHub {
>      owner = pname;

```suggestion
    owner = "go-task";
```
