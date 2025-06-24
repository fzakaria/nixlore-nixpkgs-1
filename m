From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gitbutler_0.14.19_=E2=86=92_0.14.35?=
Date: Tue, 24 Jun 2025 14:15:43 +0000
Message-ID: <419314.c3000690903@nixpkgs.nixlore.dev>
In-Reply-To: <419314@nixpkgs.nixlore.dev>
References: <419314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419314#issuecomment-3000690903
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If, [as Byron believes](https://github.com/gitbutlerapp/gitbutler/issues/9144#issuecomment-2998582950), this is caused by a dev dependency for testing, it is probably safe to patch it out and disable any effected tests for now. I believe that the upstream issue should remain open, however.
