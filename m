From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmff2: 0.82 -> 0.82-unstable-2025-02-03
Date: Tue, 18 Feb 2025 21:23:58 +0000
Message-ID: <380244.c2666959344@nixpkgs.nixlore.dev>
In-Reply-To: <380244@nixpkgs.nixlore.dev>
References: <380244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380244#issuecomment-2666959344
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the version schema, please view https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

For the updater, I assumed you wanted automatic updates from the source repo by r-ryantm. For this to happen, setting `passthru.updateScript = unstableGitUpdater { };` is a good start, perhaps some more flags are needed
