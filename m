From: "developomp" <developomp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: krunker
Date: Thu, 28 Nov 2024 11:03:12 +0000
Message-ID: <359808.c2505846657@nixpkgs.nixlore.dev>
In-Reply-To: <359808@nixpkgs.nixlore.dev>
References: <359808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359808#issuecomment-2505846657
X-GitHub-Login: developomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't this just be ran with `appimage-run`?

That would require users of the package to either:
- use CLI
- manually add desktop entries
- or install a tool to manage their AppImages

I think the benefit of a AppImage wrapper package is the ease of use *after* installation rather than the installation process itself.
