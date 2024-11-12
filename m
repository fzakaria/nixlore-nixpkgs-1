From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pybind11-stubgen: init at 2.5.1
Date: Tue, 12 Nov 2024 17:26:18 +0000
Message-ID: <355442.c2471147957@nixpkgs.nixlore.dev>
In-Reply-To: <355442@nixpkgs.nixlore.dev>
References: <355442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355442#issuecomment-2471147957
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
doCheck=false
```
For test purpose, upstream src use shell script to build pybind11 project and diff generated stub file with preset one,
the procedure require network access and cost a lot time building.
So i disabled the checkPhase.
