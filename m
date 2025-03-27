From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 27 Mar 2025 13:02:52 +0000
Message-ID: <393359.c2757957619@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2757957619
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should have https://github.com/NixOS/nixpkgs/pull/367406 (actually, for security matters, it should already be on master imo). 

Consequently, we probably want https://github.com/NixOS/nixpkgs/pull/375774 as well, to avoid needing to allow insecure packages for all the dependencies.
