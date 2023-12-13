From: "KUD-00" <KUD-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Wed, 13 Dec 2023 01:54:15 +0000
Message-ID: <267461.c1853144542@nixpkgs.nixlore.dev>
In-Reply-To: <267461@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#issuecomment-1853144542
X-GitHub-Login: KUD-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now using `pyproject = true`

I'm not sure why it seems I need to add setuptools into propagatedBuildInputs, according to this [comment](https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-1712673789), `pyproject = true` should equals to `format = setuptools`.
