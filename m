From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: revert to electron_33
Date: Sun, 16 Feb 2025 05:31:34 +0000
Message-ID: <380991.r2619542831@nixpkgs.nixlore.dev>
In-Reply-To: <380991@nixpkgs.nixlore.dev>
References: <380991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380991#pullrequestreview-2619542831
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with reverting to 33 for the reasons mentioned above. I don't believe upstream really has a hard requirement on any given Electron version (they usually just stay at the latest), and we haven't tried to match it with the default in Nixpkgs before either

I would prefer this in the `package.nix` file itself though so that this workaround is more apparent and we can be reminded to remove it -- preferably with a comment as to why, or a simple link to this PR ;)
