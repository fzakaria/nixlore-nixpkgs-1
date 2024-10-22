From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam (and friends): migrate to by-name, small cleanups all over
Date: Tue, 22 Oct 2024 22:09:54 +0000
Message-ID: <349109.c2430408014@nixpkgs.nixlore.dev>
In-Reply-To: <349109@nixpkgs.nixlore.dev>
References: <349109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349109#issuecomment-2430408014
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the correct place, but steamPackages.steam-runtime, does not have a warning and causes the evaluation to fail, with a missing error, instead of deprication error.

I dont know however if it should get the same treatment as steamArch or just a warning
