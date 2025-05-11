From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add home-assistant custom component rct-power
Date: Sun, 11 May 2025 16:52:10 +0000
Message-ID: <405715.rc2083572155@nixpkgs.nixlore.dev>
In-Reply-To: <405715.rc2082571071@nixpkgs.nixlore.dev>
References: <405715@nixpkgs.nixlore.dev> <405715.rc2082571071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405715#discussion_r2083572155
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rctclient/default.nix b/pkgs/development/python-modules/rctclient/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    #  pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "rctclient" ];
> +
> +  meta = with lib; {

Thanks for your review and sorry for the many mistakes. I had prepared this a while back and thought I had cleaned it up, but that was not the case... m(
Was successfully tested again with the applied changes on the hardware today and I hope this is good to go now.
