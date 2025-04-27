From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: stricter dependencies for rootless containers with sdnotify=healthy
Date: Sun, 27 Apr 2025 06:49:36 +0000
Message-ID: <394039.r2797440228@nixpkgs.nixlore.dev>
In-Reply-To: <394039@nixpkgs.nixlore.dev>
References: <394039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394039#pullrequestreview-2797440228
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor nit, better use `lib.optionals` which makes things more explicit, easier to reason about what's happening.
