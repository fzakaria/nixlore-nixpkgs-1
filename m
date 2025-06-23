From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.53.3 -> 3.4.0
Date: Mon, 23 Jun 2025 14:46:26 +0000
Message-ID: <417877.c2996786203@nixpkgs.nixlore.dev>
In-Reply-To: <417877@nixpkgs.nixlore.dev>
References: <417877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417877#issuecomment-2996786203
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at hydra I don't think it used to panic on darwin before. I've put go-mockery_2 on the current version in nixpkgs. It'll be interesting to see if that fixes it.

can't really run the review for macos using the gh workflow nixpkgs-review fails to build on aarch64-darwin
here's the [logs](https://github.com/FKouhai/nixpkgs-review-gha/actions/runs/15826827237/job/44610494836) for the build I might open up an issue for this as well
