From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: init at 0.12.4
Date: Sun, 14 Jan 2024 18:34:24 +0000
Message-ID: <280430.r1820282002@nixpkgs.nixlore.dev>
In-Reply-To: <280430@nixpkgs.nixlore.dev>
References: <280430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280430#pullrequestreview-1820282002
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, according to PyPI, at least Python 3.9 is required, which should be reflected in the package (e.g. using `disabled = pythonOlder "3.9";`) somewhere.
