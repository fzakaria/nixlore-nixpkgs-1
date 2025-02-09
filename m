From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Sun, 09 Feb 2025 13:13:13 +0000
Message-ID: <380196.c2646297994@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2646297994
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you're welcome to help with the staging process

i'd love to help, but i have too many commitments right now and if i take on more i'll just end up doing none of them. but besides manpower, i (looking from outside) feel like there might be a tooling problem? if it was easy to query "what did noBrokenSymlinks break", then someone probably would have done that.

> A workaround for it is to disable the broken symlink checking behavior:

if you do this, make sure you override the right one. for me it was `lldb_14` used by the vscode lldb extension :/

> I believe that's been done before and it resulted in a lot of emails

did it send an email each time a drv was rebuilt? then i can imagine it being super annoying. maybe it's possible to do something smarter? or maybe manually? e.g. when devs feel staging is mature enough, they can trigger emails to be sent for remaining broken drvs.
