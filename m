From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: align rocq-core version on overrides
Date: Mon, 10 Feb 2025 12:03:39 +0000
Message-ID: <380871.c2647789994@nixpkgs.nixlore.dev>
In-Reply-To: <380871@nixpkgs.nixlore.dev>
References: <380871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380871#issuecomment-2647789994
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl sorry I got the previous one wrong: versions of rocq-core and coq shim where not synchronized (and CI failed to catch it because rocq 9.0+rc1 and coq shim on master remained, by pure "luck", compatible for a while.
CI green both here and on https://github.com/coq-community/coq-nix-toolbox/pull/318
