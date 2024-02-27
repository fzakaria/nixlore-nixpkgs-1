From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.msal: 1.26.0 -> 1.27.0
Date: Tue, 27 Feb 2024 16:46:21 +0000
Message-ID: <290875.c1967075493@nixpkgs.nixlore.dev>
In-Reply-To: <290875@nixpkgs.nixlore.dev>
References: <290875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290875#issuecomment-1967075493
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tqdm` doesn't support Python 3.12 yet. `flask-sqlalchemy` is already broken. `adlfs` and `dvc-azure` will get updates with #286700.
