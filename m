From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] Update pythonPackages.qdarkstyle: 3.1 -> 3.2.3
Date: Sun, 17 Dec 2023 09:26:50 +0000
Message-ID: <274935.r1785407286@nixpkgs.nixlore.dev>
In-Reply-To: <274935@nixpkgs.nixlore.dev>
References: <274935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274935#pullrequestreview-1785407286
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelog seem good: https://github.com/ColinDuquesnoy/QDarkStyleSheet/blob/master/CHANGES.rst

I tested starting the affected apps:
* electron-cash
* electrum
* spyder    # gets fixed by this PR
* smb3-foundry
* vorta

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
