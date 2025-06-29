From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 7.7.5
Date: Sun, 29 Jun 2025 06:01:48 +0000
Message-ID: <420698.c3016336067@nixpkgs.nixlore.dev>
In-Reply-To: <420698@nixpkgs.nixlore.dev>
References: <420698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420698#issuecomment-3016336067
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`optional-dependencies` are now included in `dependencies` for TTS support.
I'm drafting this PR since this will fail to build until the PR I linked above is merged.
