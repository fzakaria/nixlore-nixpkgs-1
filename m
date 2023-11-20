From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add libglvnd to rpath
Date: Mon, 20 Nov 2023 17:15:59 +0000
Message-ID: <268715.c1819490139@nixpkgs.nixlore.dev>
In-Reply-To: <268715@nixpkgs.nixlore.dev>
References: <268715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268715#issuecomment-1819490139
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> though, to be fair, this wouldn't have caught it, as chromium opens just fine 🫠

Maybe there's a way to automatically check `chrome://gpu` in the test for the status of hardware acceleration? That most likely would've caught this.
