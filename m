From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plausible (staging-next)
Date: Wed, 16 Jul 2025 19:29:54 +0000
Message-ID: <424513.c3080009806@nixpkgs.nixlore.dev>
In-Reply-To: <424513@nixpkgs.nixlore.dev>
References: <424513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424513#issuecomment-3080009806
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 should really get the credit for catching it and reporting on the original change.

I'm going to close this since there's nothing left to do but wait. If you need a workaround, use a commit from prior to the last staging merge to master, or use 25.05 which is unaffected.
