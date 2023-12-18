From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-driver.browsers broken on Darwin
Date: Mon, 18 Dec 2023 21:20:24 +0000
Message-ID: <274537.c1861679141@nixpkgs.nixlore.dev>
In-Reply-To: <274537@nixpkgs.nixlore.dev>
References: <274537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274537#issuecomment-1861679141
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed for unstable as of https://github.com/NixOS/nixpkgs/pull/274477 - backport PR in https://github.com/NixOS/nixpkgs/pull/275279. Feel free to re-open if not
