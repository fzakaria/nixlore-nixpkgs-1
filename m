From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.2.3 -> 7.2.4
Date: Sun, 14 Jan 2024 22:39:01 +0000
Message-ID: <280117.c1891095357@nixpkgs.nixlore.dev>
In-Reply-To: <280117@nixpkgs.nixlore.dev>
References: <280117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280117#issuecomment-1891095357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit surprised by the amount of rebuilds. The last upgrade in #264857 was far more reasonable. Did I miss something?



I have a strong suspicion that this is because of #264024. #280372 finished ofborg eval and the few packages I checked had all mocket which recently increased it's deps dramatically.
