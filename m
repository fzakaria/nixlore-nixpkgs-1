From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle-dependency-tree-diff: init at 1.2.1
Date: Sun, 08 Jun 2025 12:31:01 +0000
Message-ID: <394440.c2954032320@nixpkgs.nixlore.dev>
In-Reply-To: <394440@nixpkgs.nixlore.dev>
References: <394440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394440#issuecomment-2954032320
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin with:
```
FAILURE: Build failed with an exception.

* What went wrong:
Could not connect to the Gradle daemon.
```
