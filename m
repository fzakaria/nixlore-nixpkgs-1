From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-sh: init at 2.4.0
Date: Wed, 04 Sep 2024 11:47:36 +0000
Message-ID: <339289.c2328741082@nixpkgs.nixlore.dev>
In-Reply-To: <339289@nixpkgs.nixlore.dev>
References: <339289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339289#issuecomment-2328741082
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaekong welcome to Nix, and thanks for your contribution!

Re the commits, you could squash the init and formatting ones into a single commit.
Keeping a `format` commit would make more sense when updating an existing derivation imho, to preserve the history.
