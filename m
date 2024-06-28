From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: workDir doesn't work
Date: Fri, 28 Jun 2024 03:05:19 +0000
Message-ID: <289422.c2196021748@nixpkgs.nixlore.dev>
In-Reply-To: <289422@nixpkgs.nixlore.dev>
References: <289422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289422#issuecomment-2196021748
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

leaving a quick note for anyone bump into this problem under nixos-24.05: `checkout@v3` seems have trouble with directory but upgrading to v4 seems to be fixing the problem.
