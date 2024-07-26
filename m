From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantlib: 1.34 -> 1.35
Date: Fri, 26 Jul 2024 05:09:19 +0000
Message-ID: <329781.c2251984815@nixpkgs.nixlore.dev>
In-Reply-To: <329781@nixpkgs.nixlore.dev>
References: <329781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329781#issuecomment-2251984815
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything looks fine to me and I don't see such the high memory usage mentioned on Matrix when compiling:
```
peak_rss           2.13GB ±  365KB
```
I'm possibly measuring it incorrectly. @b-rodrigues would you be able to build `rPackages.RQuantLib` to double check?
