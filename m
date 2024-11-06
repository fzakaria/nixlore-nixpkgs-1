From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.trx-python: init at 0.3; python312Packages.dipy: 1.7.0 -> 1.9.0
Date: Wed, 06 Nov 2024 15:33:52 +0000
Message-ID: <353282.c2460087291@nixpkgs.nixlore.dev>
In-Reply-To: <353282@nixpkgs.nixlore.dev>
References: <353282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353282#issuecomment-2460087291
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `numpy` version just needs to be relaxed:

```
ERROR Missing dependencies:
	numpy==1.23.3; python_version == "3.11" and platform_python_implementation != "PyPy"
```
