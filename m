From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipreqs: Pin to python311 because of nose.
Date: Wed, 17 Jul 2024 16:53:00 +0000
Message-ID: <327937.c2233761787@nixpkgs.nixlore.dev>
In-Reply-To: <327937@nixpkgs.nixlore.dev>
References: <327937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327937#issuecomment-2233761787
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed by #327170, which fixes `python312Packages.yarg`, the dependency of `pipreqs` that causes the error.
