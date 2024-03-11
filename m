From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-cola: 4.5.0 -> 4.6.1
Date: Mon, 11 Mar 2024 08:03:54 +0000
Message-ID: <294807.c1987825326@nixpkgs.nixlore.dev>
In-Reply-To: <294807@nixpkgs.nixlore.dev>
References: <294807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294807#issuecomment-1987825326
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks for the review! I've reformatted the file so that inputs are on individual lines. I've moved `pyproject` and added setuptools to propagatedBuildInputs. I didn't realize before, but previously I added `polib` as a nativeBuildInput, but since it is a python package probably in use at runtime I moved it to be a propagatedBuildInput as well.

Gave it another test run and could make the commits in this PR with `result/bin/cola` :+1:
