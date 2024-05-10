From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.intbitset: adopt, reformat
Date: Fri, 10 May 2024 07:42:08 +0000
Message-ID: <310477.r2049474307@nixpkgs.nixlore.dev>
In-Reply-To: <310477@nixpkgs.nixlore.dev>
References: <310477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310477#pullrequestreview-2049474307
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`format = "setuptools";` should be replaces by `pyproject = true;` and `build-system = [ setuptools ];`

Thanks
