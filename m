From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ament-build: init at 0.1.9
Date: Tue, 15 Apr 2025 11:34:17 +0000
Message-ID: <398799.c2804743005@nixpkgs.nixlore.dev>
In-Reply-To: <398799@nixpkgs.nixlore.dev>
References: <398799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398799#issuecomment-2804743005
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, forgot to mention: you'll have to `cp` or `ln -s` the lockfile before building (for example, in `postPatch`). I apologize for the confusion

This does work
