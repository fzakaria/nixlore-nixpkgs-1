From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redocly-cli: init at 1.5.0
Date: Thu, 07 Dec 2023 21:31:03 +0000
Message-ID: <272320.c1846141961@nixpkgs.nixlore.dev>
In-Reply-To: <272320@nixpkgs.nixlore.dev>
References: <272320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272320#issuecomment-1846141961
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrapped it with `REDOCLY_TELEMETRY=off` because telemetry depends on `npm` at runtime which is kind of ridiculous to me.
