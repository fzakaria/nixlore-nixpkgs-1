From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.133.7 -> 0.134.4
Date: Thu, 09 May 2024 01:45:08 +0000
Message-ID: <310202.r2047013446@nixpkgs.nixlore.dev>
In-Reply-To: <310202@nixpkgs.nixlore.dev>
References: <310202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310202#pullrequestreview-2047013446
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is now [an official .desktop file](https://github.com/zed-industries/zed/blob/v0.134.3/crates/zed/resources/zed.desktop), we should use that instead of our own. Note that it should still be called `dev.zed.Zed.desktop`, both according to XDG spec and [upstream install script behaviour](https://github.com/zed-industries/zed/pull/11337/files)

Aside from that, LGTM.
The blade-graphics hash change is expected as that is a git dependency referred to by commit hash and it has been updated recently.
