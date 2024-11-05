From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.keep
Date: Tue, 05 Nov 2024 11:02:48 +0000
Message-ID: <353771.c2456872812@nixpkgs.nixlore.dev>
In-Reply-To: <353771@nixpkgs.nixlore.dev>
References: <353771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353771#issuecomment-2456872812
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like keep used to [ship a setup.py](https://github.com/OrkoHunter/keep/tree/3241e01dfeaa6b2e58aba6ced32de44c74e04046) but [doesn't anymore](https://github.com/OrkoHunter/keep/), though this hasn't been taken care of in the package bump 361a131eca9a0 .

I can't seem to find a PR to this either. @mweinelt did you test the build, did it work for you?
