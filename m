From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: fix linking to pcsclite.h
Date: Mon, 12 Aug 2024 21:28:19 +0000
Message-ID: <334216.c2284937083@nixpkgs.nixlore.dev>
In-Reply-To: <334216@nixpkgs.nixlore.dev>
References: <334216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334216#issuecomment-2284937083
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it is failing in one of the dependencies, we should rather propagate pcslite there to fix this universally.

I *think* it's failing in the yubihsm-shell build itself, unless I'm mistaken.
