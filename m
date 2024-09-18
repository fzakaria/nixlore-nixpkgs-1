From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate packaging Rust crates separately
Date: Wed, 18 Sep 2024 09:28:28 +0000
Message-ID: <333702.c2357959044@nixpkgs.nixlore.dev>
In-Reply-To: <333702@nixpkgs.nixlore.dev>
References: <333702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333702#issuecomment-2357959044
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also forgot to mention that we could maybe share more actual crate builds between packages if we did this

Not just builds, this could enable us to experiment with dynamically-linking crates, which would allow sharing shared objects [sic] between packages, potentially saving disk space, better utilizing the FS cache, etc.
