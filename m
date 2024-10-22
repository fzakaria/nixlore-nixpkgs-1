From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zf: format, update
Date: Tue, 22 Oct 2024 05:44:27 +0000
Message-ID: <349644.r2383975997@nixpkgs.nixlore.dev>
In-Reply-To: <349644@nixpkgs.nixlore.dev>
References: <349644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349644#pullrequestreview-2383975997
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello! The diff looks good, but I encourage you to modify your nixfmt commit (b5bab72882ca6b32d3850595cace78a41e53c71f)  to [use our commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) (prefix it with `zf: `).

Also, is it possible this is a breaking change? From [the changelog](https://github.com/natecraddock/zf/releases/tag/0.10.0):

> The env variable ZF_PROMPT no longer supports terminal escape sequences. It was difficult to support this when rewriting to use libvaxis. Support for this feature may return in the future if there is interest.
> [...]
> Zf no longer does unicode normalization of the input.

If so, could you add a note to `nixos/doc/manual/release-notes/rl-2411.section.md` about it? Just mention that `zf` was updated to 0.10.0 and contained breaking changes (add a link to the changelog for that version).

Thank you!
