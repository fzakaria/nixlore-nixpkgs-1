From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: towards fixing dependencies
Date: Tue, 02 Apr 2024 06:55:42 +0000
Message-ID: <297146.c2031211526@nixpkgs.nixlore.dev>
In-Reply-To: <297146@nixpkgs.nixlore.dev>
References: <297146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297146#issuecomment-2031211526
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage is there a reason distrax is marked as broken rather than the suppressing the failing tests as is done already and as in #300648? As far as I can tell chex is used only in tests and the package functions as expected.

Maybe we should report those failures upstream.
I was not sure about their gravity.
