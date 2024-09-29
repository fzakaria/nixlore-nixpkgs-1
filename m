From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stract: init at version 0-unstable-2024-09-14
Date: Sun, 29 Sep 2024 23:05:57 +0000
Message-ID: <343811.rc1780199153@nixpkgs.nixlore.dev>
In-Reply-To: <343811@nixpkgs.nixlore.dev>
References: <343811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343811#discussion_r1780199153
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stract/Cargo.lock b/pkgs/by-name/st/stract/Cargo.lock

Did `cargoHash` from the upstream repository not work? We're trying to avoid adding these large Cargo.lock files to Nixpkgs. See #327063.
