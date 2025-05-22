From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add test for specialisations
Date: Thu, 22 May 2025 17:25:22 +0000
Message-ID: <409535.c2902021462@nixpkgs.nixlore.dev>
In-Reply-To: <409535@nixpkgs.nixlore.dev>
References: <409535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409535#issuecomment-2902021462
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We aren't.
That isn't what this test is for.
This test it to detect changes breaking automatic boot.
Like how the original iteration of https://github.com/NixOS/nixpkgs/pull/406421 did.
