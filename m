From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.json2html: init at 1.3.0
Date: Sun, 21 Jul 2024 00:26:40 +0000
Message-ID: <328745.c2241350410@nixpkgs.nixlore.dev>
In-Reply-To: <328745@nixpkgs.nixlore.dev>
References: <328745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328745#issuecomment-2241350410
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i believe this "nativeBuildInputs = [ setuptools ];" is not meant to be used, maybe askin @SuperSandro2000 will help as well.

Did you try to build without it? Build fails. What may not be necessary is the other config.

(I'm on a phone. I'm not testing anything.)
