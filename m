From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mattermost:_9.5.5_=E2=86=92_9.5.6?=
Date: Thu, 06 Jun 2024 18:39:55 +0000
Message-ID: <317284.c2153166185@nixpkgs.nixlore.dev>
In-Reply-To: <317284@nixpkgs.nixlore.dev>
References: <317284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317284#issuecomment-2153166185
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stuebinm I'm about 80% sure the High severity issue is this bug (which hasn't been disclosed yet on their security tracker, but is public on GitHub):

https://github.com/mattermost/mattermost/pull/27215

That seems rather high severity to me. The impact seems to be some sort of account hijacking if you have users that authenticate through some sort of SSO. I did not see a backport for Mattermost 8.

Note that it is not listed as affected in the [Security Updates](https://mattermost.com/security-updates/) list, but I asked on their GH.

![Screenshot_20240606_113703](https://github.com/NixOS/nixpkgs/assets/369111/dccec8f2-67be-46f1-ad20-f1050ea9e5d2)
