From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pywerview: 0.7.0 -> 0.7.1
Date: Sat, 23 Nov 2024 14:53:34 +0000
Message-ID: <357799.c2495504567@nixpkgs.nixlore.dev>
In-Reply-To: <357799@nixpkgs.nixlore.dev>
References: <357799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357799#issuecomment-2495504567
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought putting dependencies within setup.py was deprecated. I'm not very familiar with packaging, is it better if I put them back ?

The current best practice would be to specify them in `pyproject.toml`. Leaving them in `setup.py` is also fine if you like it. It's just setuptools won't automatically pickup `requirements.txt`, leaving you with broken metadata in the resulting wheel.
