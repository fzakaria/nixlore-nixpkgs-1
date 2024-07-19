From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.distutils: init at 0.70.0
Date: Fri, 19 Jul 2024 10:24:08 +0000
Message-ID: <328379.c2238852728@nixpkgs.nixlore.dev>
In-Reply-To: <328379@nixpkgs.nixlore.dev>
References: <328379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328379#issuecomment-2238852728
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would this same issue also be solved by fixing the issue that causes `setuptools` to [not provide `distutils` for us](https://github.com/NixOS/nixpkgs/pull/326321#discussion_r1675743173)?

Yes.

> I would personally feel more comfortable with that as an interim solution than depending on another random third party.

Same. But that's a mass rebuild.
