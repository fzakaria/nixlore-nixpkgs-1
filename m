From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Mon, 13 Oct 2025 14:08:57 +0000
Message-ID: <346413.rc2426469524@nixpkgs.nixlore.dev>
In-Reply-To: <346413.patch.cb71b32fe963@nixpkgs.nixlore.dev>
References: <346413@nixpkgs.nixlore.dev> <346413.patch.cb71b32fe963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346413#discussion_r2426469524
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfclient/default.nix b/pkgs/development/python-modules/cfclient/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  version = "2023.6";
> +  format = "setuptools";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "bitcraze";
> +    repo = "crazyflie-clients-python";
> +    rev = version;

Same for the other packages

```suggestion
    tag = version;
```
