From: "code-asher" <code-asher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-server_4.91.1_=E2=86=92_4.96.2?=
Date: Tue, 08 Jul 2025 19:08:29 +0000
Message-ID: <361349.c3050024778@nixpkgs.nixlore.dev>
In-Reply-To: <361349@nixpkgs.nixlore.dev>
References: <361349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361349#issuecomment-3050024778
X-GitHub-Login: code-asher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You got 4.101.2 to build??  Just by overriding sources in the overlay or did you make all the npm changes too?

If I recall correctly when I was working on this before, we were not installing some native Node modules which included the file watcher (provided by the `@parcel/watcher` package) so probably it is now being installed.
