From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2025.5.0 -> 2025.5.1
Date: Fri, 09 May 2025 17:48:26 +0000
Message-ID: <405638.rc2082218470@nixpkgs.nixlore.dev>
In-Reply-To: <405638.patch.2003eb30e4ce@nixpkgs.nixlore.dev>
References: <405638@nixpkgs.nixlore.dev> <405638.patch.2003eb30e4ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405638#discussion_r2082218470
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -411,12 +411,6 @@ python.pkgs.buildPythonApplication rec {
>  
>    # leave this in, so users don't have to constantly update their downstream patch handling
>    patches = [
> -    (fetchpatch {

Remove the input.
