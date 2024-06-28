From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Clean calibre packaging
Date: Fri, 28 Jun 2024 16:22:57 +0000
Message-ID: <321661.c2197266404@nixpkgs.nixlore.dev>
In-Reply-To: <321661@nixpkgs.nixlore.dev>
References: <321661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321661#issuecomment-2197266404
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split formatting to another commit.

> This PR avoid wrapping PYTHONPATH into program, instead I use python.withPackages and let fixupPhase replace !/usr/bin/env python to the wrapped python automatically.

Just to make sure, it doesn't use python from somewhere else right?
