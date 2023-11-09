From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.experiment-utilities: 0.3.5 -> 0.3.6
Date: Thu, 09 Nov 2023 14:05:02 +0000
Message-ID: <266466.c1803896452@nixpkgs.nixlore.dev>
In-Reply-To: <266466@nixpkgs.nixlore.dev>
References: <266466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266466#issuecomment-1803896452
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two new dependencies: `notebook <= 6.5.6` (the one in nixpkgs is 7.0.3) and `jupyter_contrib_nbextensions >= 0.7.0` (which is broken).
