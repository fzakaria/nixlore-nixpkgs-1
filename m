From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pahole: 1.26 -> 1.27
Date: Sat, 20 Jul 2024 12:03:56 +0000
Message-ID: <319160.c2241104569@nixpkgs.nixlore.dev>
In-Reply-To: <319160@nixpkgs.nixlore.dev>
References: <319160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319160#issuecomment-2241104569
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doh, thanks for the heads up.
And thanks for merging as well.

FWIW that patch was more or less refused upstream after a few exchanges with upstream, between pahole folks telling me that this belongs in kbuild, and kbuild folks saying this deserves a new .config option... let's just keep that harmless patch around for now.
