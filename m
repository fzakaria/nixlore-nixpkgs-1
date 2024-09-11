From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixpkgs-manual.lib-docs (aarch64-darwin)
Date: Wed, 11 Sep 2024 18:55:01 +0000
Message-ID: <339808.c2344441195@nixpkgs.nixlore.dev>
In-Reply-To: <339808@nixpkgs.nixlore.dev>
References: <339808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339808#issuecomment-2344441195
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gshpychka did you ever have auto-optimise-store enabled? Just wondering because I used to (before last week), so wondering if there is some kind of residual impurity after disabling it that gives me this persisting error, or if it's something else entirely.

I don't *think* so, because enabling it breaks builds for me (linked issue above).
