From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringfairy: 0.1.2-unstable-2024-05-11 -> 0.1.3-unstable-2024-06-03
Date: Wed, 26 Feb 2025 19:09:02 +0000
Message-ID: <385332.r2645610056@nixpkgs.nixlore.dev>
In-Reply-To: <385332@nixpkgs.nixlore.dev>
References: <385332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385332#pullrequestreview-2645610056
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh sweet, didn't see this release. I think we can also clean up by deleting lines 28-34 (optional darwin build inputs) since the darwin SDK refactor (I will build on darwin after to confirm it still works).
