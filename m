From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] GNOME updates 2024-12-01
Date: Tue, 03 Dec 2024 21:00:52 +0000
Message-ID: <360787.r2476743869@nixpkgs.nixlore.dev>
In-Reply-To: <360787@nixpkgs.nixlore.dev>
References: <360787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360787#pullrequestreview-2476743869
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Skimmed upstream diffs, looking okay:

- File Roller adds optional runtime dependency on `bzip3` but we do not provide other runtime dependencies either.
- There is now `install-static` meson option but `pkgsStatic.libspelling` is broken because of transitive dependencies 🤷‍♀️

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
