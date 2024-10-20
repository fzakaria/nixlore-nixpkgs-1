From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.0.0 -> 2.0.2
Date: Sun, 20 Oct 2024 13:14:54 +0000
Message-ID: <349803.c2424955864@nixpkgs.nixlore.dev>
In-Reply-To: <349803@nixpkgs.nixlore.dev>
References: <349803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349803#issuecomment-2424955864
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


 error: Package ‘deno-2.0.2’ in /nix/store/9g62p5k9fb32d3xvlgv4ky9i15bmd8kb-source/pkgs/by-name/de/deno/package.nix:100 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-apple-darwin"
         package.meta.platforms = [
           "x86_64-darwin"
           "aarch64-darwin"
           "aarch64-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [
           "x86_64-darwin"
           {
             abi = {
               abi = "n32";
             };
             cpu = {
               bits = 64;
               family = "mips";
             };
           }
         ]
       , refusing to evaluate.
