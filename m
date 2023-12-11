From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.unlzw3: init at 0.2.2
Date: Mon, 11 Dec 2023 12:11:09 +0000
Message-ID: <273204.r1775002226@nixpkgs.nixlore.dev>
In-Reply-To: <273204@nixpkgs.nixlore.dev>
References: <273204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273204#pullrequestreview-1775002226
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

format = "pyproject";
is the old way, new is
 pyproject = true;
and  is usually added in buildPythonPackage
Also, this package requires Python >= 3.7
