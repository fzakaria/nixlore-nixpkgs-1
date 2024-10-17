From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.0.18 -> 2.0.20
Date: Thu, 17 Oct 2024 08:33:55 +0000
Message-ID: <349233.rc1804346070@nixpkgs.nixlore.dev>
In-Reply-To: <349233.patch.bff96234a226@nixpkgs.nixlore.dev>
References: <349233@nixpkgs.nixlore.dev> <349233.patch.bff96234a226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349233#discussion_r1804346070
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -30,13 +30,13 @@ let
> [...]
> +  version = "2.0.20";
>  
>    src = fetchFromGitHub {
>      owner = "eclipse";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-Vs0blV2IhnlEAm0WtOartz+0vLesJfp78FNJCivRxHk=";
> +    sha256 = "sha256-oZo6J6mxMC05jJ8RXIunOMB3kptA6FElchKlg4qmuQ8=";

```suggestion
    hash = "sha256-oZo6J6mxMC05jJ8RXIunOMB3kptA6FElchKlg4qmuQ8=";
```
