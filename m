From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runiq: add workarounds for building with Rust 1.80.0
Date: Mon, 19 Aug 2024 14:48:11 +0000
Message-ID: <335826.c2296764291@nixpkgs.nixlore.dev>
In-Reply-To: <335826@nixpkgs.nixlore.dev>
References: <335826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335826#issuecomment-2296764291
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I overlooked that the version of `jen` used in `runiq` is outdated. Might not be too hard to fix this upstream after all
