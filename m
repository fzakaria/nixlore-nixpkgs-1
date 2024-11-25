From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstatus: add `grep` to `nativeBuildInputs` for `darwin`
Date: Mon, 25 Nov 2024 16:24:51 +0000
Message-ID: <359036.c2498478871@nixpkgs.nixlore.dev>
In-Reply-To: <359036@nixpkgs.nixlore.dev>
References: <359036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359036#issuecomment-2498478871
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2498459684 I strongly suspect there is some weird Heisenbug causing `grep` to nondeterministically not end up in the `stdenv` or store corruption to happen or something, rather than the Python SDK bootstrap change actually affecting that.
