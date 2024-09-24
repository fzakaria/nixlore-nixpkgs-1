From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode description is misleading
Date: Tue, 24 Sep 2024 07:55:53 +0000
Message-ID: <342046.c2370494860@nixpkgs.nixlore.dev>
In-Reply-To: <342046@nixpkgs.nixlore.dev>
References: <342046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342046#issuecomment-2370494860
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something can be open source but unfree, meaning you can inspect and modify the source code, but you aren't allowed to just do with it whatever you want.

You're confusing Open Source and Source-Available. Please read [the definition of open source](https://opensource.org/osd). In the context of this situation, there's no difference between OSS and FOSS/FLOSS, by the way.

> If VSCode wasn't open source, you wouldn't have the multitude of forks that exist.

Those are not forks of VSCode, they're forks of Code-OSS. And the reason why they exist is because [VSCode is not open](https://code.visualstudio.com/license).

I understand the confusion. [This repo](https://github.com/microsoft/vscode) is called `vscode`, but the actual product in it is called Code-OSS, as you can see in the README. Microsoft uses it to build VSCode.
