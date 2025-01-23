From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayws: update source hash
Date: Thu, 23 Jan 2025 12:08:59 +0000
Message-ID: <376088.c2609647725@nixpkgs.nixlore.dev>
In-Reply-To: <376088@nixpkgs.nixlore.dev>
References: <376088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376088#issuecomment-2609647725
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could add a version test `  passthru.tests.version = testers.testVersion { package = carapace; };` if you are scared it happens again
