From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: euporie (TUI jupyter notebook)
Date: Sat, 08 Feb 2025 17:45:46 +0000
Message-ID: <374033.c2645870323@nixpkgs.nixlore.dev>
In-Reply-To: <374033@nixpkgs.nixlore.dev>
References: <374033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374033#issuecomment-2645870323
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Ivan Smoliakov (2025-01-17 18:37 CET):
> Cool. BTW, what repo is it? Because I mostly work with GitHub PRs.

Sorry for the late reply.
I did some cleanup and updated to the latest version;
Here's the working branch:
https://codeberg.org/euxane/nixpkgs/compare/master..master-pkgs-euporie

After checking out that branch, the program can be tested with:

```sh
nix-shell \
    -I nixpkgs=./ \
    -p "python3.withPackages(ps: with ps; [ euporie ])" \
    --command euporie-notebook
```

Please feel free to resubmit this as a GitHub PR if all looks good!
