From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python39Packages.setuptools-scm
Date: Tue, 25 Mar 2025 16:07:35 +0000
Message-ID: <392672.c2751783185@nixpkgs.nixlore.dev>
In-Reply-To: <392672@nixpkgs.nixlore.dev>
References: <392672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392672#issuecomment-2751783185
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like tomli was updated and the dependency now refers to tomli 2.2.1 in unstable which is too new for setuptools-scm with python < 3.11.
