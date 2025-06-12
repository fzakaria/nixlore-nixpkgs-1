From: "make-42" <make-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_packet:_0.4.0_=E2=86=92_0.5.1?=
Date: Thu, 12 Jun 2025 18:01:17 +0000
Message-ID: <416076.c2967750945@nixpkgs.nixlore.dev>
In-Reply-To: <416076@nixpkgs.nixlore.dev>
References: <416076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416076#issuecomment-2967750945
X-GitHub-Login: make-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It compiles and runs fine on my machine! I use en-US as a locale so I can't reproduce your issue unless I use a VM. However from what I can see, it's supposed to be included in the `data/resources/plugins/packet_nautilus.py` file at `line 113` on build time. It seems to be installed correctly. The only way I think it could be going wrong is if the locale dir isn't being found properly.
