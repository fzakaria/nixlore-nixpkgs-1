From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge-gui: patch source to support Qt 6.8
Date: Wed, 06 Nov 2024 16:36:41 +0000
Message-ID: <350283.c2460260895@nixpkgs.nixlore.dev>
In-Reply-To: <350283@nixpkgs.nixlore.dev>
References: <350283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350283#issuecomment-2460260895
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've replaced my `sed` scripts with the Arch patches. For (my own) reference I made the patches using:
```
git remote add proton https://github.com/ProtonMail/proton-bridge.git
git fetch proton pull/502/head:pr-502
git format-patch master..pr-502 \
  --full-index \
  --stat \
  --summary \
  --cover-from-description=message \
  --base=auto \
  --relative=internal/frontend/bridge-gui/
```
