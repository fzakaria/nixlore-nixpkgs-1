From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add an extraPackages option
Date: Sun, 05 Jan 2025 17:32:33 +0000
Message-ID: <371084.c2571697780@nixpkgs.nixlore.dev>
In-Reply-To: <371084@nixpkgs.nixlore.dev>
References: <371084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371084#issuecomment-2571697780
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       … from call site
         at /home/runner/work/nixpkgs/nixpkgs/nixos/modules/services/web-apps/nextcloud.nix:326:21:
          325|
          326|     extraPackages = mkOption {
             |                     ^
          327|       type = types.listOf types.package;

       error: function 'mkOption' called with unexpected argument 'exampleText'
       at /home/runner/work/nixpkgs/nixpkgs/lib/options.nix:67:5:
           66|   mkOption =
           67|     {
             |     ^
           68|     # Default value used when no definition is given in the configuration.
```

This looks very much like it's related to this PR.
