From: "vindard" <vindard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.33.6 -> 0.33.11
Date: Thu, 04 Apr 2024 18:06:37 +0000
Message-ID: <274231.c2037866568@nixpkgs.nixlore.dev>
In-Reply-To: <274231@nixpkgs.nixlore.dev>
References: <274231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274231#issuecomment-2037866568
X-GitHub-Login: vindard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pyxels @anton-dessiatov might be a silly question but how did you all get the updated hash for `fetchYarnDeps`? I'm trying to test v0.33.12 right now and can't get the build past that point after I update the `fetchFromGitHub` hash

**_Edit:_**
Ah nevermind, found the issue. It's a change in the yarn.lock format [here](https://github.com/tilt-dev/tilt/pull/6313) that causes a similar issue to [this](https://github.com/NixOS/nixpkgs/issues/254369)
