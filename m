From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marimo: 0.9.1 -> 0.9.9
Date: Fri, 01 Nov 2024 23:40:41 +0000
Message-ID: <348012.c2452723924@nixpkgs.nixlore.dev>
In-Reply-To: <348012@nixpkgs.nixlore.dev>
References: <348012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348012#issuecomment-2452723924
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed this PR and opened https://github.com/NixOS/nixpkgs/pull/353022.

- I tried using the github source (which contains tests) but most of them fail (most probably because of network access)
- Also, some static assets seem to only be available in the pypi archive
- I explicitly disabled the tests (`doCheck = false`)

Feel free to take my changes if you want, or we can also merge #353022 directly, as you prefer.
