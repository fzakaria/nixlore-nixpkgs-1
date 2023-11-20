From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-land: init at 0.19.4
Date: Mon, 20 Nov 2023 15:50:10 +0000
Message-ID: <267725.c1819325623@nixpkgs.nixlore.dev>
In-Reply-To: <267725@nixpkgs.nixlore.dev>
References: <267725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267725#issuecomment-1819325623
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some of the things in elmPackages yes -- we would just loose the ability to do semi-automatic updates. For other things, definitely the ones that use bin-wrap package, we can't or at least we don't know how. One package was already ported but it's hard to find a motivation since it seems to make maintenance harder and can't be applied universally.
