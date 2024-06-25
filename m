From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scipy: 1.13.1 -> 1.14.0
Date: Tue, 25 Jun 2024 13:21:15 +0000
Message-ID: <322340.c2188951752@nixpkgs.nixlore.dev>
In-Reply-To: <322340@nixpkgs.nixlore.dev>
References: <322340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322340#issuecomment-2188951752
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the approval @SuperSandro2000. Do you have a Darwin machine at hand to test this? I'm asking because [upstream's release notes](https://scipy.github.io/devdocs/release/1.14.0-notes.html#highlights-of-this-release) mention `Accelerate` related changes to the Darwin build and I'm not sure if they are compiled right now out of the box.
