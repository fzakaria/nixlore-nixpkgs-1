From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb_2021: 2021.13.0 -> 2021.12.0
Date: Wed, 25 Jun 2025 10:08:15 +0000
Message-ID: <418720.c3004197950@nixpkgs.nixlore.dev>
In-Reply-To: <418720@nixpkgs.nixlore.dev>
References: <418720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418720#issuecomment-3004197950
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Prince213 Did this work for you? I'm still getting the same build error that you were in your issue.

Got it working by also overriding nix-init and nurl to build from master branch
