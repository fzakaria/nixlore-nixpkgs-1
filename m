From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_akkoma:_3.10.4_=E2=86=92_3.11.0?=
Date: Mon, 04 Mar 2024 17:49:31 +0000
Message-ID: <291553.c1977142236@nixpkgs.nixlore.dev>
In-Reply-To: <291553@nixpkgs.nixlore.dev>
References: <291553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291553#issuecomment-1977142236
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on aarch64-linux and everything is working fine!

Unrelated but is it still necessary to keep the pname as "pleroma" because of mixRelease?
I tried changing it to "akkoma", the service is starting fine and things seem to behave normal.
