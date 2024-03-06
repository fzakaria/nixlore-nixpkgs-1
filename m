From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pynvml: refactor
Date: Wed, 06 Mar 2024 16:53:03 +0000
Message-ID: <293631.c1981344293@nixpkgs.nixlore.dev>
In-Reply-To: <293631@nixpkgs.nixlore.dev>
References: <293631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293631#issuecomment-1981344293
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bcdarwin Did you test before I force-pushed? The tests can't possibly have worked inside of the sandbox, right?

No, I didn't test - I forgot the PR was marked draft and assumed that some tests could run against cudatoolkit and the others were skipped or something, but you're right that they all error out. (Hopefully #256230 is merged soon and then we can enable them via passthru though.)
