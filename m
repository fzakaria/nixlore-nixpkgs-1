From: "john-rodewald" <john-rodewald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pinocchio: Disable test that fails on darwin
Date: Sun, 24 Nov 2024 14:48:10 +0000
Message-ID: <358668.c2496042928@nixpkgs.nixlore.dev>
In-Reply-To: <358668@nixpkgs.nixlore.dev>
References: <358668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358668#issuecomment-2496042928
X-GitHub-Login: john-rodewald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks ! I suggest to remove an extra (), but this is not blocking for me.

Went for it as I have no preference. :) 

> Upstream deactivation was because of github actions runners, but I can't reproduce that on my hardware.

That's odd; on my `aarch64-darwin` machine the test does not pass.
