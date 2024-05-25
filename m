From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-shuttle: 0.39.0 -> 0.45.0
Date: Sat, 25 May 2024 07:39:33 +0000
Message-ID: <314100.r2078815778@nixpkgs.nixlore.dev>
In-Reply-To: <314100@nixpkgs.nixlore.dev>
References: <314100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314100#pullrequestreview-2078815778
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I wonder: They _do_ ship a `Cargo.lock` in the repository, just not at the location we would expect it for the `cargo-lock` binary.

I think we can use it anyways and remove our `Cargo.lock` from this repository, can't we?

Reviewed-by: matthiasbeyer <matthiasbeyer@users.noreply.github.com>
