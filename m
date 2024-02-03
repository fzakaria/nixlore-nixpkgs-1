From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfmixtool: fix build
Date: Sat, 03 Feb 2024 07:51:51 +0000
Message-ID: <285893.c1925203108@nixpkgs.nixlore.dev>
In-Reply-To: <285893@nixpkgs.nixlore.dev>
References: <285893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285893#issuecomment-1925203108
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If substantial changes are made to `imagemagick` which cause a failure to `pdfmixtool`'s test, this should be detected by `nixpkgs-review`, right?

Changes to imagemagick cause too many rebuilds to run nixpkgs-review.
