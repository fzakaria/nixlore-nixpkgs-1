From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayshot 1.3.0 -> 1.3.1
Date: Mon, 08 Apr 2024 06:42:20 +0000
Message-ID: <302017.c2041974890@nixpkgs.nixlore.dev>
In-Reply-To: <302017@nixpkgs.nixlore.dev>
References: <302017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302017#issuecomment-2041974890
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Package looks good functionality-wise.
> 
> Please squash your commits together into the following two chunks:
> 
>     * `maintainers: add id3v1669`
> 
>     * `wayshot: 1.3.0 -> 1.3.1`
> 
> 
> Also, you can pass arguments to `cargo test` via `checkFlags = [ ... ];`. Maybe that can be used to skip only the tests that are actually broken?

Done. 
Regarding testing, I would agree with you if developers actually used some of those tests, but right now, they are irrelevant for this release.
Check please [this message](https://github.com/waycrate/wayshot/pull/114#issuecomment-2041169730), pr for integration testing is still WIP.
