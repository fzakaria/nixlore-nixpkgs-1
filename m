From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] talecast: init at 0.1.39
Date: Wed, 03 Jul 2024 16:11:47 +0000
Message-ID: <321113.r2156861527@nixpkgs.nixlore.dev>
In-Reply-To: <321113@nixpkgs.nixlore.dev>
References: <321113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321113#pullrequestreview-2156861527
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

just thought of this: we can fetch from crates.io here instead of github to target the actual `0.1.39`. this makes sure `passthru.updateScript` works as intended and also fixes `tests.version` (as it's failing right now due to including the `-unstable` version suffix)
