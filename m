From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_pferd_3.6.0_=E2=86=92_3.8.1?=
Date: Tue, 22 Apr 2025 10:34:03 +0000
Message-ID: <375777.c2820897624@nixpkgs.nixlore.dev>
In-Reply-To: <375777@nixpkgs.nixlore.dev>
References: <375777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375777#issuecomment-2820897624
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs backport for #356724 and #399251 (and the 3.8.1 update, once it arrives). Automatic backport failed, probably due to the treewide reformat.

Program fits into "Services that would fail without up-to-date client software" so any change is backportable.
