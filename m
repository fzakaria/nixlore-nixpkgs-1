From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add boot.tmp.useZram option
Date: Sat, 24 May 2025 13:59:07 +0000
Message-ID: <320917.c2906846985@nixpkgs.nixlore.dev>
In-Reply-To: <320917@nixpkgs.nixlore.dev>
References: <320917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320917#issuecomment-2906846985
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In your local nixpkgs checkout, do each of these commands. Note: origin refers to `github.com/NixOS/nixpkgs`, you may have named that remote differently. The third command will open a text editor, replace all (except the first) occurences of pick with `s`

```
git switch wip-zram-as-tmp
git fetch origin master
git rebase -i origin/master
```
