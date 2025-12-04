From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate packaging Rust crates separately
Date: Thu, 04 Dec 2025 20:38:21 +0000
Message-ID: <333702.c3614233247@nixpkgs.nixlore.dev>
In-Reply-To: <333702@nixpkgs.nixlore.dev>
References: <333702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333702#issuecomment-3614233247
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking about this recently and wanted to see just how large a full vendor of all of crates.io would be:
https://github.com/RossSmyth/fetch-cargo-index

It also shows that processing all the crates can be pretty fast, processing all of them only took like 30 seconds. Have some ideas on how to go about this but not sure if/when I can do so. I also have this to attempt to mitigate some of the crappiness of our current packaging:
https://github.com/NixOS/nixpkgs/pull/458881
