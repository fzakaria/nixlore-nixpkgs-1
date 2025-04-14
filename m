From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 14 Apr 2025 12:46:59 +0000
Message-ID: <393359.c2801600264@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2801600264
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No blockers for **acme**. Just note that the test suite covering nginx/Httpd/caddy compatibility is not part of hydra at the moment due to another change being needed to prevent flakiness. For context see https://github.com/NixOS/nixpkgs/issues/374792#issuecomment-2629203727
