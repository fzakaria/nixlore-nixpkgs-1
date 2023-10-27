From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish error with ``su -`` but not with ``su``
Date: Fri, 27 Oct 2023 10:11:01 +0000
Message-ID: <261236.c1782654831@nixpkgs.nixlore.dev>
In-Reply-To: <261236@nixpkgs.nixlore.dev>
References: <261236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261236#issuecomment-1782654831
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce.
Judging from the logs, it seems to be caused by `fishPlugins.foreign-env`.
