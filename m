From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch `umockdev` to `strictDeps = true;`
Date: Mon, 22 Jan 2024 11:34:50 +0000
Message-ID: <280697.c1903817058@nixpkgs.nixlore.dev>
In-Reply-To: <280697@nixpkgs.nixlore.dev>
References: <280697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280697#issuecomment-1903817058
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not really a bug or a build failure, more of a feature request.

The expression in nixpkgs doesn't set `strictDeps = true`, as the build with it being set would fail. Someone needs to sit down and figure out why. I propose starting with the code of the two failed tests, seeing if something is missing from nativeCheckInputs.

Happy to review a PR, but I don't have the bandwidth to drive this.
