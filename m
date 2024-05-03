From: "Lagoja" <Lagoja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeclarity: fix Darwin build
Date: Fri, 03 May 2024 19:26:13 +0000
Message-ID: <308153.c2093638357@nixpkgs.nixlore.dev>
In-Reply-To: <308153@nixpkgs.nixlore.dev>
References: <308153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308153#issuecomment-2093638357
X-GitHub-Login: Lagoja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Running on Rosetta Darwin, I'm now seeing:~
Ok, I'm now seeing the `JY64f` vendor hash on all 4 systems. I'll update the PR. Not sure how I was able to build with the old hash previously

```
         specified: sha256-AnC04Ij0DhLfZctOH7rOQxIClHfSeSQ4G6aylNTQ15M=
            got:    sha256-JY64fqzNBpo9Jwo8sWsWTVVAO5zzwxwXy0A2bgqJHuU=
```
