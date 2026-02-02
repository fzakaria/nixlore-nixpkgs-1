From: "ink-splatters" <ink-splatters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape: fails to launch on aarch64-darwin
Date: Mon, 02 Feb 2026 11:56:10 +0000
Message-ID: <383860.c3834688157@nixpkgs.nixlore.dev>
In-Reply-To: <383860@nixpkgs.nixlore.dev>
References: <383860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383860#issuecomment-3834688157
X-GitHub-Login: ink-splatters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump!

The issue has been stale for a while. 

Is anyone planning to look into it again  @jtojnar @x123 @Luflosi?

Brief googling showed that filenames of the icons might be not what is expected by the loader.

See [blueman-project/blueman#2312 (comment 2033825620)](https://github.com/blueman-project/blueman/issues/2312#issuecomment-2033825620)

If you need help, I can try to have a look into it when I have time (probably soon).

UPD: Actually, the issue has been fixed in version `46.2` of Adwaita Icon theme [blueman-project/blueman#2312 (comment 2140908276)](https://github.com/blueman-project/blueman/issues/2312#issuecomment-2140908276)
