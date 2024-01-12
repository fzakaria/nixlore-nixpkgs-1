From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mupdf-headless: init at 1.23.6
Date: Fri, 12 Jan 2024 10:27:47 +0000
Message-ID: <280285.c1888832905@nixpkgs.nixlore.dev>
In-Reply-To: <280285@nixpkgs.nixlore.dev>
References: <280285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280285#issuecomment-1888832905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't quite sure whether to call it `mupdf-headless` or `mupdf_headless`. Any opinions? 

``-`` is prefered especially in python land.

> Also, should I change the `pname` of the headless version?

Sure, if you want to. Anything that breaks because of this was using pname not correct anyway.
We would need to replace it in src.url and probably in the desktop item to be less confusing.
