From: "MatthiasValvekens" <MatthiasValvekens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python312Packages.pyhanko`
Date: Sun, 17 Nov 2024 16:39:50 +0000
Message-ID: <355162.c2481361778@nixpkgs.nixlore.dev>
In-Reply-To: <355162@nixpkgs.nixlore.dev>
References: <355162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355162#issuecomment-2481361778
X-GitHub-Login: MatthiasValvekens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this should've been addressed in the latest release(s) of `pyhanko` (`0.25.3`), `certomancer` (`0.12.3`) and `pyhanko-certvalidator` (`0.26.5`). Sorry for the long wait to get this incompatibility with the development branch of `asn1crypto` fixed. It required some coordinated changes in all three libraries to solve it in a way that didn't require a PyPI release of `asn1crypto` first, so it took a while before I could find the time to solve all those issues in one fell swoop.
