From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_stirling-pdf_0.26.1_=E2=86=92_0.28.3?=
Date: Tue, 03 Sep 2024 10:45:10 +0000
Message-ID: <339229.c2326203942@nixpkgs.nixlore.dev>
In-Reply-To: <339229@nixpkgs.nixlore.dev>
References: <339229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339229#issuecomment-2326203942
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging :)

> I wasn't sure how to do the update correctly, having never touched Gradle packaging.

There was a big rework of the gradle packaging process using the new `mitm-cache` helper program.
The PR's `update.sh` shows an example of how update the cache.
