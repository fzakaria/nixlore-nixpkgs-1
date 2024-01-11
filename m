From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.polars` version should be 0.20.0 but hash points to a different version
Date: Thu, 11 Jan 2024 00:12:28 +0000
Message-ID: <280031.c1885964313@nixpkgs.nixlore.dev>
In-Reply-To: <280031@nixpkgs.nixlore.dev>
References: <280031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280031#issuecomment-1885964313
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might be worth setting the version back to `0.19.12` in the meantime so the package will build on a cache miss.
