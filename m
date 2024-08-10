From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate packaging Rust crates separately
Date: Sat, 10 Aug 2024 19:24:19 +0000
Message-ID: <333702.c2282253034@nixpkgs.nixlore.dev>
In-Reply-To: <333702@nixpkgs.nixlore.dev>
References: <333702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333702#issuecomment-2282253034
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Note: git does not deduplicate within `blob` objects. A pack of objects may have cross-object deduplication performed by compression, but this isn't part of the object model itself. Source: I recently read through stuff like [upstream docs on the object model](https://shafiul.github.io/gitbook/1_the_git_object_model.html) while implementing tools which don't use the porcelain.)
