From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki-js: ssl to database & dynamic user issue
Date: Tue, 26 Nov 2024 09:20:34 +0000
Message-ID: <359176.c2500082047@nixpkgs.nixlore.dev>
In-Reply-To: <359176@nixpkgs.nixlore.dev>
References: <359176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359176#issuecomment-2500082047
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no ssl option in settings.db which renders connection to a non-ssl postgresql server impossible.

The settings attribute is freeform, so you should be able to just add the `ssl` setting.

So I don't see anything actionable here.
