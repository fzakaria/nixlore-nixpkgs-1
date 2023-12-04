From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_mpvScripts.uosc:_4.7.0_=E2=86=92_5.1.1?=
Date: Mon, 04 Dec 2023 11:51:07 +0000
Message-ID: <270962.c1838475727@nixpkgs.nixlore.dev>
In-Reply-To: <270962@nixpkgs.nixlore.dev>
References: <270962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270962#issuecomment-1838475727
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the name of the environment variable, while upstreaming the change:
it's not an issue for nixpkgs users (who use `wrapMpv`) but `ZIGGY` seemed like a name collision would be too likely in general.
