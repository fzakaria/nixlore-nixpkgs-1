From: "colons" <colons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio: 5.0.11 -> 5.1.2
Date: Tue, 19 Dec 2023 23:07:36 +0000
Message-ID: <275012.c1863595543@nixpkgs.nixlore.dev>
In-Reply-To: <275012@nixpkgs.nixlore.dev>
References: <275012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275012#issuecomment-1863595543
X-GitHub-Login: colons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this PR misses something important that #274657 talks about: how are people who have a license that doesn't cover 5.1 supposed to handle this update? i don't understand why there should be a line drawn at 6.0, since there are definitely people who have licenses that will stop working when they can't opt to stick with 5.0 instead of 5.1. this is a backwards incompatibility (ie. a major upgrade as far as semver is concerned), and the assertion that 'a vast majority of users have an active upgrade plan' is unfounded, as far as i can tell
