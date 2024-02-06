From: "jugendhacker" <jugendhacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.13.0 -> 0.13.2
Date: Tue, 06 Feb 2024 17:37:08 +0000
Message-ID: <286744.c1930444694@nixpkgs.nixlore.dev>
In-Reply-To: <286744@nixpkgs.nixlore.dev>
References: <286744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286744#issuecomment-1930444694
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The corresponding test file wasn't edited since https://github.com/superseriousbusiness/gotosocial/commit/16275853eb8a43e0b113d476b896de53585c1281 which is already included in 0.13.0-rc1, so my guess is that they were already faulty in 0.13.0

Further more one of the developers confirmed to me [in their matrix chat](https://matrix.to/#/!rRxGvbqttRFxCdsLgU:superseriousbusiness.org/$Hbqdmc3kex_dKJa0AhfOWLrOOvYfSMeXUlC4uJNbnJw?via=superseriousbusiness.org&via=matrix.org&via=pixie.town) that they also observed those tests failing sometimes
