From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.itk: init at 5.4.0
Date: Thu, 29 Aug 2024 04:27:39 +0000
Message-ID: <337775.c2316690815@nixpkgs.nixlore.dev>
In-Reply-To: <337775@nixpkgs.nixlore.dev>
References: <337775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337775#issuecomment-2316690815
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `x86_64-darwin` Hydra build times out seemingly in the same way as https://github.com/NixOS/nixpkgs/pull/277465. No errors are thrown but the build is simply incredibly slow for unknown reasons. [update: disabled on non-x86_64-linux]
