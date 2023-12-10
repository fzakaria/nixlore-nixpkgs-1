From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.llama-index: init at 0.9.13
Date: Sun, 10 Dec 2023 18:27:58 +0000
Message-ID: <273251.c1849043232@nixpkgs.nixlore.dev>
In-Reply-To: <273251@nixpkgs.nixlore.dev>
References: <273251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273251#issuecomment-1849043232
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintainer commit should also be before the package addition.
Easily done with:
```sh
git reset --soft HEAD~3
git restore --staged .
git add maintainers
git commit -m "maintainers: add paretoOptimalDev"
git add .
git commit -m "python3Packages.llama-index: init at 0.9.13"
git push --force
```
