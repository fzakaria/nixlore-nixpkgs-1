From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-assistant: 2025.4.2 -> 2025.4.3
Date: Sun, 20 Apr 2025 15:14:34 +0000
Message-ID: <400270.rc2051745682@nixpkgs.nixlore.dev>
In-Reply-To: <400270.patch.b9a395baeb69@nixpkgs.nixlore.dev>
References: <400270@nixpkgs.nixlore.dev> <400270.patch.b9a395baeb69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400270#discussion_r2051745682
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
> @@ -78,6 +78,12 @@ let
>    };
>  
>    extraPytestFlagsArray = {
> +    backup = [
> +      "--snapshot-update"

I don't think that's a good idea. Rather disable the one test that's failing.
