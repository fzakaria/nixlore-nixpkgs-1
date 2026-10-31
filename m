From: "EnzyZero" <EnzyZero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rider: Couldn't find a valid ICU package installed on the system
Date: Sat, 31 Oct 2026 13:48:44 +0000
Message-ID: <404880.c6544207914@nixpkgs.nixlore.dev>
In-Reply-To: <404880@nixpkgs.nixlore.dev>
References: <404880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404880#issuecomment-6544207914
X-GitHub-Login: EnzyZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3\. I found a fix.
>         configuration.nix:
>           programs.nix-ld.enable = true;
>           programs.nix-ld.libraries = with pkgs; [
>             icu
>           ];

Worked like a charm, thanks!
