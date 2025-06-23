From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Mon, 23 Jun 2025 11:56:47 +0000
Message-ID: <392710.c2996193456@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-2996193456
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not planning on updating this PR to support vectorchord 0.4.3 since that would again require some patching to work with rustc 1.87 (they updated their rust unstable version). Most of the changes are rust toolchain upgrades anyway.
Also seems like upstream is planning to move to rust stable when 1.89 comes out (7th Aug): https://github.com/tensorchord/VectorChord/commit/e068d51fd6f178a627db5ed951c844521555884f

Regarding the allocator changes, I've continued that conversion here: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2161435680
