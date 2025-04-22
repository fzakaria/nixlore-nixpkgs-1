From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting/confusing documentation regarding vendoring patches
Date: Tue, 22 Apr 2025 18:48:25 +0000
Message-ID: <400873.c2822189747@nixpkgs.nixlore.dev>
In-Reply-To: <400873@nixpkgs.nixlore.dev>
References: <400873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400873#issuecomment-2822189747
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch urls with `/pull` are a bad idea when the PR is still open, as it could change at any time. That's the motivation behind suggesting that we vendor.

Another option could be to fetch via reference to the exact commit explicitly, and add a comment linking to the PR. GH doesn't garbage collect commits generally, for GH it may be okay. But for other code platforms we may need to vendor.

For patches that are "published elsewhere", a mere fork shouldn't qualify, the patch should be independently published (e.g. as many distros do) in a way that is more or less permanently accessible.
