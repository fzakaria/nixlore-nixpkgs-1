From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.aiomisc: 17.5.2 -> 17.5.4
Date: Sun, 17 Mar 2024 20:08:17 +0000
Message-ID: <296726.r1941578939@nixpkgs.nixlore.dev>
In-Reply-To: <296726@nixpkgs.nixlore.dev>
References: <296726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296726#pullrequestreview-1941578939
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`logging-journald` should only be required on Linux and `setuptools` can be removed
