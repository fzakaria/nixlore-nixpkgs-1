From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `setBuildTargets` work in more cases
Date: Wed, 17 Jan 2024 17:50:38 +0000
Message-ID: <265925.c1896305435@nixpkgs.nixlore.dev>
In-Reply-To: <265925@nixpkgs.nixlore.dev>
References: <265925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265925#issuecomment-1896305435
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a better function. I think this should be two functions now. I am going to add `justOneStaticExecutable`, which can and should disable tests
