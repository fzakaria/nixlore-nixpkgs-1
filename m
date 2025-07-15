From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Tue, 15 Jul 2025 21:46:21 +0000
Message-ID: <425529.c3075833336@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3075833336
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess quick hack like this can also be applied here for now (both set to false)
https://github.com/NixOS/nixpkgs/pull/425561

did you confirm that is solves your font issue ?

----

 I had a look at a diffoscope between this PR and this pr plus disabling structured attrs and separatedebuginfo and the diff does has no significant matches for "font". Sometimes mixing font cache from stable with fontconfig from unstable fails, could it be the issue here ?
