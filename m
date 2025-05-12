From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {copier,corallium,ctt}: make copier a package, add ctt and dependencies
Date: Mon, 12 May 2025 12:05:44 +0000
Message-ID: <295245.c2872296772@nixpkgs.nixlore.dev>
In-Reply-To: <295245@nixpkgs.nixlore.dev>
References: <295245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295245#issuecomment-2872296772
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copier needs to be added as a python package because it is a python dependency for copier-template-tester.

Also because you might need a specific set of packages installed along with copier, for example [if you're using jinja extensions](https://copier.readthedocs.io/en/stable/configuring/#jinja_extensions) in your template.
