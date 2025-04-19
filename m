From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nightlight: init
Date: Sat, 19 Apr 2025 21:33:41 +0000
Message-ID: <400178.c2816874309@nixpkgs.nixlore.dev>
In-Reply-To: <400178@nixpkgs.nixlore.dev>
References: <400178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400178#issuecomment-2816874309
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream's Cargo.lock is *extremely* old, and the fetcher is unable to parse it because it lacks the `checksum` field found in newer Rust projects. You can ask upstream to update their lockfile, or generate a patch yourself.

Are you sure you want to add a project that's been unmaintained for over 4 years to Nixpkgs? Are there really no replacements for this?
