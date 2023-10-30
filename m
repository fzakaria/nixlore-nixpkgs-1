From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: trurl@0.8 (test failure with unreleased upstream fix)
Date: Mon, 30 Oct 2023 18:39:23 +0000
Message-ID: <264377.c1785828635@nixpkgs.nixlore.dev>
In-Reply-To: <264377@nixpkgs.nixlore.dev>
References: <264377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264377#issuecomment-1785828635
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@montchr Thank you very much for reporting this & asking upstream about the situation!

> They'll be releasing a new version soon, after finishing work on another issue. Looks like maybe in the next few days based on the threads, so probably best just to wait.

I agree, if it's within the next few days. I'll open a PR to update trurl as soon as the release hits.

Although, since it's a trivial patch, we might as well pull the patch fixing this in ourselves. I can quickly whip up a PR for this, would be no trouble.
