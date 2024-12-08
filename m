From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-aoc: init at 0.3.8
Date: Sun, 08 Dec 2024 05:58:14 +0000
Message-ID: <362859.c2525433764@nixpkgs.nixlore.dev>
In-Reply-To: <362859@nixpkgs.nixlore.dev>
References: <362859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362859#issuecomment-2525433764
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo Thanks for your review! While applying your suggestion to add the version test (which didn't work at first, because 0.3.7 contained a bug which caused `--version` to report a wrong version) I noticed that a newer version 0.3.8 has been released on crates.io (but not on GitHub). Since their [README.md](https://github.com/gobanos/cargo-aoc?tab=readme-ov-file#install-cargo-aoc) recommends installing the package using `cargo install` anyway, I now also fetch the source from crates.io
