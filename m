From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Mon, 08 Jan 2024 11:31:37 +0000
Message-ID: <279488.rc1444482393@nixpkgs.nixlore.dev>
In-Reply-To: <279488@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#discussion_r1444482393
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ebpf-usb/default.nix b/pkgs/os-specific/linux/ebpf-usb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, bcc
> +, makeWrapper
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "ebpf-usb";
> +  version = "unstable-2022-04-03";
> +  format = "other";

I need to remember, but I think it was "deprecated":

 
```suggestion
  pyproject = false; 
```
