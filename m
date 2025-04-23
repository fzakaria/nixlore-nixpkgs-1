From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu_scripts: 0-unstable-2025-04-14 -> 0-unstable-2025-04-23
Date: Wed, 23 Apr 2025 14:16:28 +0000
Message-ID: <401058.r2787465057@nixpkgs.nixlore.dev>
In-Reply-To: <401058@nixpkgs.nixlore.dev>
References: <401058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401058#pullrequestreview-2787465057
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The licence should be set more specifically to `lib.licenses.mit` instead of `lib.licenses.free`.

The package outputs look good, although I would like to note that the repository’s README and LICENSE files are included in the script directory. They could be moved to `share/doc` for example, for cleanliness, but this is not important in my opinion.

The package update itself is fine, but I’d recommend to drop `rec` or use `finalAttrs`, set the source `repo` name literally, and correct `meta.license` in additional commits.
