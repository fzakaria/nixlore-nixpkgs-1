From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] yaziPlugins: init
Date: Thu, 10 Apr 2025 00:56:52 +0000
Message-ID: <396196.c2791285851@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196#issuecomment-2791285851
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realised that it would probably be better if the `GITHUB_HEADER` declaration is moved up and the mention of GITHUB_TOKEN is just replaced by `"${GITHUB_HEADER[@]}"`. It is more consistent and does behave more robustly. 

> > Then the shell parameter extension in line 28 is incorrect. It would need to be `${GITHUB_TOKEN:-}` instead of `"${GITHUB_TOKEN:-u ":$GITHUB_TOKEN"}"`
> 
> Not sure when that got changed, thanks
> 
> EDIT: oh nvm that was in your script that I started with

I am sadly not very proficient at bash.
