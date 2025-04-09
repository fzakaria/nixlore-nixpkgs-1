From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espup: Set passthru.updateScript
Date: Wed, 09 Apr 2025 22:56:31 +0000
Message-ID: <392535.c2791153234@nixpkgs.nixlore.dev>
In-Reply-To: <392535@nixpkgs.nixlore.dev>
References: <392535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392535#issuecomment-2791153234
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ahhh, the `updateScript` is missing a `rev-prefix = "v";` i should've ran the updateScript before approving.

i'll make a PR removing the updateScript
