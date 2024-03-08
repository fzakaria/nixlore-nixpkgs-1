From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mattermost:_9.5.1_=E2=86=92_9.5.2?=
Date: Fri, 08 Mar 2024 18:58:24 +0000
Message-ID: <294336.c1986241528@nixpkgs.nixlore.dev>
In-Reply-To: <294336@nixpkgs.nixlore.dev>
References: <294336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294336#issuecomment-1986241528
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A question for the package maintainers: the update to the newer 9.5.x ESR version was not backported to `release-23.11`, and the mattermost version there is thus still 8.1.x, which now also has a security update to 8.1.11.

Should that be updated separately, or the jump to the new ESR backported, so that `release-23.11` also contains 9.5.2 and follows further 9.5.x releases? (perhaps a useful data point for this: upstream support for 8.1.x [ends on 2024-05-15](https://docs.mattermost.com/upgrade/extended-support-release.html), a month and a half [earlier than support for NixOS 23.11 should end](https://nixos.org/manual/nixos/stable/release-notes#sec-release-23.11))
