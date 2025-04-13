From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nheko shows blank window
Date: Sun, 13 Apr 2025 10:26:12 +0000
Message-ID: <333009.c2799895740@nixpkgs.nixlore.dev>
In-Reply-To: <333009@nixpkgs.nixlore.dev>
References: <333009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333009#issuecomment-2799895740
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this problem for a while now. I finally took the time to PR a fix. Had I only known, it would be that easy, I would have done this earlier.

I would appreciate reviewing and testing of #398322 
Just unsetting `QT_STYLE_OVERRIDE` did fix the blank window for me, hope it does the same for you.
