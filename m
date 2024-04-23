From: "mt103vps" <mt103vps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: aacgain: autoreconf: error: 'configure.ac' is required
Date: Tue, 23 Apr 2024 16:12:45 +0000
Message-ID: <273907.c2072841751@nixpkgs.nixlore.dev>
In-Reply-To: <273907@nixpkgs.nixlore.dev>
References: <273907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273907#issuecomment-2072841751
X-GitHub-Login: mt103vps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error:
       … <borked>

         at «none»:0: (source not available)

       … while calling the 'import' builtin

         at «string»:1:18:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCCr pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                  ^

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: file 'nixpkgs' was not found in the Nix search path (add itsing $NIX_PATH or -I)

       at «none»:0: (source not available)
