From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Tue, 07 Jan 2025 22:23:41 +0000
Message-ID: <361006.c2576342964@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2576342964
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> well, it clearly does not fail 100% of the time for me :)

Because you're hitting a different problem than the one this issue is about - that's exactly what I'm saying. This issue is specifically about `test_consume_existing_file` failing with a `Too many open files` error, which seems like a system limit which got introduced somehow at some point only on specific machines but fails 100% of the time on machines where it fails, when you're having a `xdist` related issue on another, different test (`testDocumentPageCountMigrated`), that's not 100% reproducible on the same machine.
