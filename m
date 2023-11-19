From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simp_le: 0.17.0 -> 0.20.0
Date: Sun, 19 Nov 2023 14:32:13 +0000
Message-ID: <266533.r1738633131@nixpkgs.nixlore.dev>
In-Reply-To: <266533@nixpkgs.nixlore.dev>
References: <266533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266533#pullrequestreview-1738633131
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please call pre and post hooks in the overridden check phase.
