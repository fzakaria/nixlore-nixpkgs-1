From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Fri, 30 May 2025 18:07:14 +0000
Message-ID: <392710.c2923062461@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-2923062461
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR to vectorchord 0.4.2. I've included the rustc 1_87.nix file as a commit that should be deleted once staging is merged to master (fingers crossed the rust team isn't accidentally pinged, I've converted the PR to draft to avoid that).

Notable changes include further patches for compatibility of unstable features, cargo-pgrx update, and addition of rust-jemalloc-sys to buildInputs.
