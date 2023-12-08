From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pymyob: init at 1.2.24
Date: Fri, 08 Dec 2023 16:50:44 +0000
Message-ID: <272705.c1847515514@nixpkgs.nixlore.dev>
In-Reply-To: <272705@nixpkgs.nixlore.dev>
References: <272705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272705#issuecomment-1847515514
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried the change:
format = "setuptools";
to
pyproject = true;
