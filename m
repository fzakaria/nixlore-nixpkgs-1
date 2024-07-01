From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openssh:_9.7p1_->_9.8p1_(fixes_CVE-2024-6387_?= =?utf-8?q?=E2=80=9CregreSSHion=E2=80=9D_RCE)?=
Date: Mon, 01 Jul 2024 09:00:32 +0000
Message-ID: <323753.c2199611534@nixpkgs.nixlore.dev>
In-Reply-To: <323753@nixpkgs.nixlore.dev>
References: <323753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323753#issuecomment-2199611534
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's be optimistic here in the interests of getting the fix out ASAP.  We can still monitor for test/build failures and fix them as follow up.  Hydra will run the NixOS tests before updating nixos-unstable{,-small} anyway.
