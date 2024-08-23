From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-terminal: 6.0.13 -> 6.0.14
Date: Fri, 23 Aug 2024 08:16:15 +0000
Message-ID: <336566.c2306550814@nixpkgs.nixlore.dev>
In-Reply-To: <336566@nixpkgs.nixlore.dev>
References: <336566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336566#issuecomment-2306550814
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream tag is wrong, and there are actually no functional updates.

deepinos actually does not use the github tag, it is determined by modifying changlog，tag 6.0.13 in deepin is older then tag 6.0.13 in github （Because [this PR]( https://github.com/linuxdeepin/deepin-terminal/pull/345) was merged after rebasing to master， the real tag should be  the code before the rebase）
