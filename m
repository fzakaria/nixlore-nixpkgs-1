From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_systemd_257.6_=E2=86=92_257.7?=
Date: Sat, 28 Jun 2025 01:26:35 +0000
Message-ID: <420522.c3014802676@nixpkgs.nixlore.dev>
In-Reply-To: <420522@nixpkgs.nixlore.dev>
References: <420522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420522#issuecomment-3014802676
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into this. There's some issues with our bootctl patch. It's easy to get a patch that's similar but I need to verify that it doesn't create new problems, and I'd really like to just fix the original bug so we don't need the patch.
