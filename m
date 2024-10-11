From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nheko: clean up
Date: Fri, 11 Oct 2024 04:04:32 +0000
Message-ID: <341831.c2406513731@nixpkgs.nixlore.dev>
In-Reply-To: <341831@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831#issuecomment-2406513731
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the Hydra commit should go in its own PR so it can be reviewed separately by the security and release teams rather than being folded into a clean‐up. It’s also not totally clear to me where the `allowUnfree` and `inHydra` settings are coming from. The rest of the PR LGTM.
