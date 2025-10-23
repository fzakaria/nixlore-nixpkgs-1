From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval failure: postgrey socket options
Date: Thu, 23 Oct 2025 18:26:08 +0000
Message-ID: <263479.c3438509750@nixpkgs.nixlore.dev>
In-Reply-To: <263479@nixpkgs.nixlore.dev>
References: <263479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263479#issuecomment-3438509750
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still strapped for time, but happy to review PRs. I'd accept a workaround for now, but would like to review a solution, informed by https://github.com/NixOS/nixpkgs/pull/254790 (feel free to inline any library code with the postgrey module, until we've got something merged to `lib/`)
