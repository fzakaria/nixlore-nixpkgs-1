From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix tests in darwin sandbox
Date: Thu, 24 Apr 2025 17:36:22 +0000
Message-ID: <401214.c2828367597@nixpkgs.nixlore.dev>
In-Reply-To: <401214@nixpkgs.nixlore.dev>
References: <401214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401214#issuecomment-2828367597
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie Do you have `sandbox` set to `true`, or `relaxed`?

@prusnak Please don't do that. I did not have time to answer your question till now: generally, we don't conditionalize on that, since it only affects Darwin. However, some drvs do it.
