From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: remove stdenv fully
Date: Wed, 19 Mar 2025 05:04:39 +0000
Message-ID: <391178.c2735345288@nixpkgs.nixlore.dev>
In-Reply-To: <391178@nixpkgs.nixlore.dev>
References: <391178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391178#issuecomment-2735345288
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing will break in‐tree (anything that causes warnings can’t be part of the release jobset anyway), but it might break external users. We could probably get away with just making it a `throw`.
