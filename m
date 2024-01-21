From: "e-nikolov" <e-nikolov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clamav-freshclam.service
Date: Sun, 21 Jan 2024 06:06:15 +0000
Message-ID: <282450.c1902526209@nixpkgs.nixlore.dev>
In-Reply-To: <282450@nixpkgs.nixlore.dev>
References: <282450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282450#issuecomment-1902526209
X-GitHub-Login: e-nikolov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar error but for [golink ](https://github.com/tailscale/golink) which comes from a separate flake not in nixpkgs

```
error:
       … while checking flake output 'nixosConfigurations'

       … while checking the NixOS configuration 'nixosConfigurations.home-nix'

       … while calling the 'head' builtin

         at /nix/store/kwd6lmx004rkv2r00vj3fcg5ijfvnagk-source/lib/attrsets.nix:960:11:

          959|         || pred here (elemAt values 1) (head values) then
          960|           head values
             |           ^
          961|         else

       (stack trace truncated; use '--show-trace' to show the full trace)

       error:
       Failed assertions:
       - golink.service is ordered after 'network-online.target' but doesn't depend on it
Error: Process completed with exit code 1.
```
