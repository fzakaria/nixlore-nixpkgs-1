From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayshot 1.3.0 -> 1.3.1
Date: Sun, 07 Apr 2024 10:27:08 +0000
Message-ID: <302017.r1984965509@nixpkgs.nixlore.dev>
In-Reply-To: <302017@nixpkgs.nixlore.dev>
References: <302017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302017#pullrequestreview-1984965509
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package looks good functionality-wise.

Please squash your commits together into the following two chunks:
* `maintainers: add id3v1669`
* `wayshot: 1.3.0 -> 1.3.1`

Also, you can pass arguments to `cargo test` via `checkFlags = [ ... ];`. Maybe that can be used to skip only the tests that are actually broken?
