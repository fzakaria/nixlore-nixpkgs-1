From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage_2: init at 2.0.0, move tests to runTest
Date: Tue, 17 Jun 2025 16:26:40 +0000
Message-ID: <417549.c2981026438@nixpkgs.nixlore.dev>
In-Reply-To: <417549@nixpkgs.nixlore.dev>
References: <417549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417549#issuecomment-2981026438
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @herbetom, your test fixes were helpful and I gave you credit in the commit message. I've included the runTest and version-split improvements, and made the decision to rename the package. I still am hesitant to mark the older releases EOL as I want to backport this.
