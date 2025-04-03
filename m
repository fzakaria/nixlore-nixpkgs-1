From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inv-sig-helper: 0-unstable-2025-03-27 -> 0-unstable-2025-04-03
Date: Thu, 03 Apr 2025 19:31:26 +0000
Message-ID: <395818.rc2027618209@nixpkgs.nixlore.dev>
In-Reply-To: <395818.patch.cd8ab2609459@nixpkgs.nixlore.dev>
References: <395818@nixpkgs.nixlore.dev> <395818.patch.cd8ab2609459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395818#discussion_r2027618209
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inv-sig-helper/package.nix b/pkgs/by-name/in/inv-sig-helper/package.nix
> @@ -16,13 +16,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "iv-org";
>      repo = "inv_sig_helper";
> -    rev = "1c70bf6375d9f31a459d8d1e409dd3fb5d5f175c";
> -    hash = "sha256-MGU7MXFZkJjM0OGiqxs2RQGbPaiRB23w78iZKSo/4hk=";
> +  rev = "9073c15822c33ffefa27b55ef2d05fbddfc03273";
> +  hash = "sha256-HVaux1QzN625f9rS2J1i3es/ZMjvVqKTY6MvBdcgg/o=";

```suggestion
    rev = "9073c15822c33ffefa27b55ef2d05fbddfc03273";
    hash = "sha256-HVaux1QzN625f9rS2J1i3es/ZMjvVqKTY6MvBdcgg/o=";
```
The formatting is invalid.
