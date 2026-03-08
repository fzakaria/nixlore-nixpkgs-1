From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicost: init at 1.1.18
Date: Sun, 08 Mar 2026 16:23:03 +0000
Message-ID: <301782.c4019392695@nixpkgs.nixlore.dev>
In-Reply-To: <301782@nixpkgs.nixlore.dev>
References: <301782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301782#issuecomment-4019392695
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this package is built with `buildPythonApplication`, it must end up as a Python module in `pkgs/development/python-modules/packageName/`, and then the main programme, if there is one, must be called from `pkgs/by-name/ki/kicost`.

This is horribly wrong.



> I can even give you an example where this had to be done exactly like that, precisely because I had to do it exactly like that.: #396754

If you really read reviewers' comment you'll find nobody asked you to do that, and your final change is not like what you said above.

Please take some time to read documentation.
