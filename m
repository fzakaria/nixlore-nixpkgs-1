From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: 1.34.2 -> 1.37.0
Date: Thu, 26 Dec 2024 15:10:35 +0000
Message-ID: <364971.c2562875375@nixpkgs.nixlore.dev>
In-Reply-To: <364971@nixpkgs.nixlore.dev>
References: <364971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364971#issuecomment-2562875375
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In 1.37.0 they fixed the lockfile, but the "Oops! Something went wrong" runtime issue still persists since 1.35.0

In the logs it says about a missing Mesa GBM thing. I think it's because they changed how the dynamic loader loads the drivers and I am figuring out what to add to buildInputs to fix that.
