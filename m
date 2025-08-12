From: "sh4k095" <sh4k095@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.tensorpotential: init at 0.5.1
Date: Tue, 12 Aug 2025 20:04:02 +0000
Message-ID: <420514.c3180850520@nixpkgs.nixlore.dev>
In-Reply-To: <420514@nixpkgs.nixlore.dev>
References: <420514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420514#issuecomment-3180850520
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient, thank you for reviewing my PR. Upon your request to specify the dependencies, I noticed that one of them ([matscipy](https://github.com/libAtoms/matscipy/tree/master)) is missing in nixpkgs. I created another PR to contribute it ([433184](https://github.com/NixOS/nixpkgs/pull/433184)). Unfortunately I didn't get matscipy to build. I assume this PR would need to wait until 433184 is merged. Could you perhaps have a look at that PR as well?

Also:

> ### Important:
> 
> The original license of the package (ASL, _Academic Software License_) is not present in `lib.licenses`. It has been changed to `gpl2Only` in my expression just to get it to evaluate, but this needs to be corrected.
