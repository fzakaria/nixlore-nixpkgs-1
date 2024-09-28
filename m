From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wireshark: 4.2.6 -> 4.4.2
Date: Sat, 28 Sep 2024 00:44:02 +0000
Message-ID: <344914.c2380322081@nixpkgs.nixlore.dev>
In-Reply-To: <344914@nixpkgs.nixlore.dev>
References: <344914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344914#issuecomment-2380322081
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had this issue aswell with the two stuck pytestCheckPhase. The processes for each were stuck sleeping, probably a race condition.
I am not sure if this is related to my changes though since the Github Actions went through fine
