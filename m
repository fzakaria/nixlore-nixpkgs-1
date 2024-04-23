From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Tue, 23 Apr 2024 03:58:53 +0000
Message-ID: <296461.c2071362347@nixpkgs.nixlore.dev>
In-Reply-To: <296461@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#issuecomment-2071362347
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found some usability issues: while the basic functionality does work, I think the patch for conda I added makes it really fragile. Setting the environment variable `PYTHONPATH` breaks the `conda` executable, which brings it full circle to this comment: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1554998157
