From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus: add per-instance lxcfs and disk hot-resize
Date: Wed, 15 Jan 2025 02:32:46 +0000
Message-ID: <340542.c2591511145@nixpkgs.nixlore.dev>
In-Reply-To: <340542@nixpkgs.nixlore.dev>
References: <340542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340542#issuecomment-2591511145
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hot-disk resize is storage backend dependent and not supported on disk driver. skipping adding a test.
lxcfs works as intended and is handled in #373920
