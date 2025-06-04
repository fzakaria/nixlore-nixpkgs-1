From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprgraphics: revert switch to spng
Date: Wed, 04 Jun 2025 15:06:25 +0000
Message-ID: <413682.c2940397102@nixpkgs.nixlore.dev>
In-Reply-To: <413682@nixpkgs.nixlore.dev>
References: <413682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413682#issuecomment-2940397102
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, that is information that i can work with!
Now i understand why cairo is not a candidate - we are making progress.

Still leaves the question: why not the reference implementation `libpng`, and instead `spng`? Especially if the goal is compatibility, then the reference implementation seems like an obvious choice to me.
