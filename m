From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lkl: 2022-08-08 -> 2025-03-20 (+ by-name move and maintainer update)
Date: Sun, 16 Mar 2025 18:50:15 +0000
Message-ID: <389211.c2727590540@nixpkgs.nixlore.dev>
In-Reply-To: <389211@nixpkgs.nixlore.dev>
References: <389211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389211#issuecomment-2727590540
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Picked a (self-authored) patch from upstream to fix an ABI mismatch that is relevant on i686. It does not pass CI on upstream as-is (as it does not work on Ubuntu) and won't get merged there in the current state, but it seems to work just fine for us. Is this something that nixpkgs allows from a policy standpoint?~~
