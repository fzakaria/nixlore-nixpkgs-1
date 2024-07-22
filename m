From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.extruct: 0.16.0 -> 0.17.0
Date: Mon, 22 Jul 2024 07:53:10 +0000
Message-ID: <327291.c2242316780@nixpkgs.nixlore.dev>
In-Reply-To: <327291@nixpkgs.nixlore.dev>
References: <327291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327291#issuecomment-2242316780
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And the `mealie` tests would not work due to #326296

`mealie` breaks on `python312` because of the issue with `python-ldap`
and `mealie` breaks on `python311` because of the issue with `python-extruct`

So depending on what version of python is the best for serving mealie on, it may or may not help
