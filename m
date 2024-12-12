From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.django-q: fix build
Date: Thu, 12 Dec 2024 17:13:07 +0000
Message-ID: <364654.c2539541677@nixpkgs.nixlore.dev>
In-Reply-To: <364654@nixpkgs.nixlore.dev>
References: <364654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364654#issuecomment-2539541677
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt The preprocess-cancellation patch dropped in b7b24b5141011be77636d42cee4d2a39624cb012 was not obsolete. WIthout it, setuptools can't find the metadata. But using poetry-core works.
