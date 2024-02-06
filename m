From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: crda "Database signature verification failed. Invalid or empty regulatory file, note: a binary regulatory file should be used"
Date: Tue, 06 Feb 2024 10:53:32 +0000
Message-ID: <286715.c1929263106@nixpkgs.nixlore.dev>
In-Reply-To: <286715@nixpkgs.nixlore.dev>
References: <286715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286715#issuecomment-1929263106
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting https://github.com/NixOS/nixpkgs/pull/286012 fixes it
