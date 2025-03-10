From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: add nushell-integration test
Date: Mon, 10 Mar 2025 18:38:07 +0000
Message-ID: <381384.c2711496431@nixpkgs.nixlore.dev>
In-Reply-To: <381384@nixpkgs.nixlore.dev>
References: <381384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381384#issuecomment-2711496431
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would recommend to add the test to zoxide, not to nushell. zoxide has an integration for nushell, not vice versa.

@ck3d I had thought of this too. But since the most likely cause for a failure is a nushell upgrade, I thought it would be better to put the test here.
On the other hand, the required action to fix it would probably be a zoxide package update.

Perhaps the zoxide package maintainers have some thoughts on this? (cc @ysndr @cole-h @SuperSandro2000)
