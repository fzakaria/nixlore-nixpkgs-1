From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.json2html: init at 1.3.0
Date: Sat, 20 Jul 2024 23:31:53 +0000
Message-ID: <328745.c2241333721@nixpkgs.nixlore.dev>
In-Reply-To: <328745@nixpkgs.nixlore.dev>
References: <328745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328745#issuecomment-2241333721
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errors as:

> ModuleNotFoundError: No module named 'setuptools'

Add:

> nativeBuildInputs = [ setuptools ];

(I'm not a Python programmer, I'm not sure if this needs propagation, and I can't really test this [lack of context], it could be something else.)
