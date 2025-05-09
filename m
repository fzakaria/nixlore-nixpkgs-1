From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2025.5.0 -> 2025.5.1
Date: Fri, 09 May 2025 17:57:31 +0000
Message-ID: <405638.rc2082235253@nixpkgs.nixlore.dev>
In-Reply-To: <405638.rc2082218470@nixpkgs.nixlore.dev>
References: <405638@nixpkgs.nixlore.dev> <405638.rc2082218470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405638#discussion_r2082235253
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -411,12 +411,6 @@ python.pkgs.buildPythonApplication rec {
>  
>    # leave this in, so users don't have to constantly update their downstream patch handling
>    patches = [
> -    (fetchpatch {

Pre-commit hooks when. Statix could do that job just as well. 🙄
