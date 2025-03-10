From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib-rs: init at 0.4.2-unstable-2025-03-04
Date: Mon, 10 Mar 2025 16:13:01 +0000
Message-ID: <388731.r2671536347@nixpkgs.nixlore.dev>
In-Reply-To: <388731@nixpkgs.nixlore.dev>
References: <388731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388731#pullrequestreview-2671536347
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think it is necessary to package Rust libraries. Packages that need this will automatically pull it in. We typically only package Rust binaries.
