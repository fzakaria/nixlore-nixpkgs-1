From: "mvillafuertem" <mvillafuertem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: pin python311
Date: Tue, 09 Jul 2024 09:19:51 +0000
Message-ID: <325207.c2217132425@nixpkgs.nixlore.dev>
In-Reply-To: <325207@nixpkgs.nixlore.dev>
References: <325207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325207#issuecomment-2217132425
X-GitHub-Login: mvillafuertem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This hasn't made it to `nixos-unstable` or `nixpkgs-unstable` yet -- you can watch the progress of this PR to various channels [here](https://nixpk.gs/pr-tracker.html?pr=325207).
> 
> In the meantime, you could override the python version with something like
> 
> ```
> pkgs.awscli2.override {
>   python3 = pkgs.python311;
> };
> ```

I tried this but it didn't work, good thing it is now on unstable. Thanks
