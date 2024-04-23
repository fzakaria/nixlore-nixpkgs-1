From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JChemPaint
Date: Tue, 23 Apr 2024 17:27:39 +0000
Message-ID: <305551.c2072988756@nixpkgs.nixlore.dev>
In-Reply-To: <305551@nixpkgs.nixlore.dev>
References: <305551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305551#issuecomment-2072988756
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I wasn't too successful. JChemPaint seems to be in bad shape. The last commit is from 4 years ago and was only a version bump. The last release is 12 years old, half of the links, including prebuilt apps, on the website are 404 and building from source fails as they still require Java 7 and Maven in nixpkgs just refuses. Seems pretty dead unfortunately :/

I don't really require 2D molecular editors and did all skeleton structures in LaTeX with chemfig, but Molsketch looks comparable, is packaged and was working well on my quick try now.
