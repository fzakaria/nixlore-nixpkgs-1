From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vectorcode_0.5.6_=E2=86=92_0.6.7?=
Date: Wed, 14 May 2025 19:31:11 +0000
Message-ID: <407093.c2881332098@nixpkgs.nixlore.dev>
In-Reply-To: <407093@nixpkgs.nixlore.dev>
References: <407093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407093#issuecomment-2881332098
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened a PR: #407134

> If someone could point out how the hash has been obtained I would update the package myself.

You can set the hash to `lib.fakeHash` and build it, which should fail and output you the correct one.
