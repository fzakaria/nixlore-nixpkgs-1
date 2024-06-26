From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Wed, 26 Jun 2024 17:25:03 +0000
Message-ID: <322042.c2192257681@nixpkgs.nixlore.dev>
In-Reply-To: <322042@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#issuecomment-2192257681
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm the guide is not clear what to do in cases other than init or version bumps. Is the init example a very specific example of a more generic capability? For example, the guide says for initial commits to write the commit message as `<package>: init at <version>`, but is a more generic message like `<package>: <action> at <version>` possible? So writing `python3Packages.ffcv: bugfixes at 1.0.0` or `python3Packages.ffcv: fix tests at 1.0.0` are valid?
