From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Thu, 16 Jan 2025 06:01:04 +0000
Message-ID: <373494.c2594601811@nixpkgs.nixlore.dev>
In-Reply-To: <373494@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#issuecomment-2594601811
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I need you to merge the two commits:
>
>     1. Make your change I suggested and commit it. Now you have three commits.
>
>     2. `git rebase -i HEAD~3` to rebase the last three commits

I don't seem to have this quite right. I had too many, I tried to squash several of mine into the latest and accidentally committed changes to the other ones I didn't partake.
```
pick 59155b95914e devede: 4.17.0 → 4.19.0
pick effda74e948c bundletool: 1.17.2 → 1.18.0
pick 6eae496f0445 cirrus-cli: 0.133.2 → 0.134.0
pick 241e340e28e6 cursor → add darwin, modify update script, add maintainer
s 8b035ca8afff formatted nixfmt
s df6d5105d03c cursor → add darwin, modify update script, add maintainer
s 2c0859ae7e71 formatted nixfmt
s b17fb21b484d Update pkgs/by-name/co/code-cursor/package.nix
s 322dcc4a4228 Update pkgs/by-name/co/code-cursor/package.nix
s 1d61bfb24673 Update pkgs/by-name/co/code-cursor/package.nix
s ab6658e342b6 Update pkgs/by-name/co/code-cursor/package.nix
```
https://github.com/user-attachments/assets/cab551bf-9f7f-4f9b-8f4c-b4613455ae3d
