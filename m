From: "TheTaoOfSu" <TheTaoOfSu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] deutex: init at 5.2.3
Date: Fri, 23 May 2025 20:21:14 +0000
Message-ID: <410144.c2905728734@nixpkgs.nixlore.dev>
In-Reply-To: <410144@nixpkgs.nixlore.dev>
References: <410144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410144#issuecomment-2905728734
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errors are complaining about my maintainers variable not being defined, but it's there in the release branch. It may be related to the fact that I tried to backport my first PR, #409104, at about the same time, so the tests probably ran before that other PR made it in with my maintainers entry.
