From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-conventional-commits: init at 2.7.2
Date: Tue, 21 Jan 2025 18:11:15 +0000
Message-ID: <373930.r2565333640@nixpkgs.nixlore.dev>
In-Reply-To: <373930@nixpkgs.nixlore.dev>
References: <373930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373930#pullrequestreview-2565333640
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything besides `installPhase` looks great. I haven't tested functionality but seems like the only difference after removing it is that the upstream CLI logic uses the file name instead of `git-conventional-commits`.
