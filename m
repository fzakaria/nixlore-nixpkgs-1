From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Fri, 21 Mar 2025 18:12:36 +0000
Message-ID: <355847.c2744111123@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2744111123
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's because the [comparison script](https://github.com/NixOS/nixpkgs/blob/2a9b93cff7bab4775e94acbcb665e1a29ce70d97/ci/eval/compare/maintainers.nix#L51-L72) tries to match "changed files" with derivations.

I wonder if it should try to evaluate/check meta.maintainers of changed files too.
