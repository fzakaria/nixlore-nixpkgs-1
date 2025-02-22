From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Sat, 22 Feb 2025 09:14:01 +0000
Message-ID: <373576.c2676113570@nixpkgs.nixlore.dev>
In-Reply-To: <373576@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#issuecomment-2676113570
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
┃        error: attempt to call something which is not a function but a string: ""
┃        at /nix/store/772c8hcijqrfm31x24m3dggb28snpb8d-source/nixos/modules/services/misc/sonarr.nix:162:24:
┃           161|         LoadCredential = lib.optional (cfg.apiKeyFile != null) "SONARR__AUTH__APIKEY:${cfg.apiKeyFile}";
┃           162|         ExecStartPre = lib.optionalString (cfg.apiKeyFile != null) pkgs.writeShellScript "sonarr-apikey" ''
┃              |                        ^
┃           163|           if [ ! -s config.xml ]; then
```
