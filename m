From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.6.1 -> 1.7.3
Date: Sat, 23 Mar 2024 14:01:09 +0000
Message-ID: <297984.c2016503434@nixpkgs.nixlore.dev>
In-Reply-To: <297984@nixpkgs.nixlore.dev>
References: <297984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297984#issuecomment-2016503434
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `metal` is required for the build, this means that upstream now has Xcode as a non-free dependency, so the package should be marked as broken on darwin.
