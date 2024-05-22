From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_tailscale_1.58.2_=E2=86=92_1.66.4_on_23.11_?= =?utf-8?q?due_to_security_vulnerability?=
Date: Wed, 22 May 2024 13:47:39 +0000
Message-ID: <313678.c2124845746@nixpkgs.nixlore.dev>
In-Reply-To: <313678@nixpkgs.nixlore.dev>
References: <313678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313678#issuecomment-2124845746
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you try to do the obvious thing and just bump the numbers, it won't build because it needs Go 1.22.0 whilst this release of NixOS has 1.21.9 :(.

I'm not sure how or if I should be trying to work around that...
