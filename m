From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_librsvg:_2.58.3_=E2=86=92_2.59.2?=
Date: Thu, 30 Jan 2025 08:53:03 +0000
Message-ID: <377446.c2623879441@nixpkgs.nixlore.dev>
In-Reply-To: <377446@nixpkgs.nixlore.dev>
References: <377446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377446#issuecomment-2623879441
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the tests fail on Darwin. I vaguely recall some differences wrt MIME handling (maybe glib does not use shared-mime-info there) so perhaps that is the issue. We should either figure out how to make that being picked up or disable the tests there.
