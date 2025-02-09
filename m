From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Sun, 09 Feb 2025 07:45:45 +0000
Message-ID: <380196.c2646111116@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2646111116
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rust builds the entirety of `crates.io` for changes that might cause backward incompatibility, because they care.

If you care, you're welcome to help with the staging process (join #staging:nixos.org), and watch for failed builds.  It's a balance of how long do we hold back important changes (some of which are security fixes) for the small remaining number of build regressions, so the more people who are working on those regressions, the fewer they will be.
