From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tweag-credential-helper: init at 0.0.5
Date: Wed, 11 Jun 2025 15:11:50 +0000
Message-ID: <415858.c2963218114@nixpkgs.nixlore.dev>
In-Reply-To: <415858@nixpkgs.nixlore.dev>
References: <415858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415858#issuecomment-2963218114
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The naming came to be for the following reasons:
- `credential-helper` is too generic (as mentioned above)
- The GitHub repo would have weird duplication if it was named "tweag/tweag-credential-helper"
- When submitting to the Bazel Central Registry, I chose a name that is prefixed with `tweag-`, since it has no concept of organizations or namespaces: https://registry.bazel.build/modules/tweag-credential-helper
