From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.xdis: support new python minor versions
Date: Mon, 21 Oct 2024 07:52:01 +0000
Message-ID: <350138.r2381212809@nixpkgs.nixlore.dev>
In-Reply-To: <350138@nixpkgs.nixlore.dev>
References: <350138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350138#pullrequestreview-2381212809
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of "format = "setuptools"" use "pyproject = false", if possible "pyproject = true"
