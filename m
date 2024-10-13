From: "gianni-rosato" <gianni-rosato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_svt-av1-psy_2.2.1_=E2=86=92_2.2.1-A?=
Date: Sun, 13 Oct 2024 06:46:07 +0000
Message-ID: <347481.c2408849809@nixpkgs.nixlore.dev>
In-Reply-To: <347481@nixpkgs.nixlore.dev>
References: <347481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347481#issuecomment-2408849809
X-GitHub-Login: gianni-rosato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is probably worth updating for every major release of SVT-AV1-PSY. The new `--noise-norm-strength` is disabled by default for tunes 0, 1, 2, & 4, but enabled on Tune 3 and does (in my opinion) make a decent difference there
