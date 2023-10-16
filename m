From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli uses wrong dependencies
Date: Mon, 16 Oct 2023 17:53:21 +0000
Message-ID: <261386.c1764987346@nixpkgs.nixlore.dev>
In-Reply-To: <261386@nixpkgs.nixlore.dev>
References: <261386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261386#issuecomment-1764987346
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto thanks for reporting this issue, I'll remove the override and open a PR (tagging this issue), when I started maintaining the package, there were lots of those overrides, not sure if they are necessary anymore.

I'll review the other python package overrides as well, and make sure that they are not (harmful in the same way currently).
