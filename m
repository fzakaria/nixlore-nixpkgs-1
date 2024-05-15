From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 124.0.6367.201 -> 125.0.6422.60
Date: Wed, 15 May 2024 19:15:16 +0000
Message-ID: <311923.r2058818459@nixpkgs.nixlore.dev>
In-Reply-To: <311923@nixpkgs.nixlore.dev>
References: <311923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311923#pullrequestreview-2058818459
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looked at the changes and looks good to me.

Successfully ran the update using
```bash
env NIXPKGS_ALLOW_UNFREE=1 nix run github:jnsgruk/nixpkgs/chrome-update-script-safety#google-chrome --impure
```

Note that after this is merged, you'd need to backport this PR along with the d95e9bf3a61395f00b18379d9fb6388d3e6645f9 commit, as it can't be backported automatically.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
