From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-get-all: init at 1.4.1
Date: Sat, 24 May 2025 22:20:46 +0000
Message-ID: <409704.c2907209053@nixpkgs.nixlore.dev>
In-Reply-To: <409704@nixpkgs.nixlore.dev>
References: <409704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409704#issuecomment-2907209053
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethancedwards8 can you tell me why it fails with `error: undefined variable 'version'` now after removing `with lib` from the `meta` block?
