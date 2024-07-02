From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs eval time is increasing too fast
Date: Tue, 02 Jul 2024 02:25:03 +0000
Message-ID: <320528.c2201696637@nixpkgs.nixlore.dev>
In-Reply-To: <320528@nixpkgs.nixlore.dev>
References: <320528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2201696637
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reduce the size of nixpkgs

I just want to point out that, for darwin at least, there has seen substantial eval regressions even for a single package. I brought this up in matrix and was told that its probably because the bootstrapping chain getting longer.

I'm sure that evaluation performance of all packages is very important for NixOS maintainers, but just want to add that even little people like me are feeling eval performance pain in narrower context, and that won't be fixed by removing unmaintained packages :)
