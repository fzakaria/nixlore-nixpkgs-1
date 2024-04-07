From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldproxy: init at 0.31.4
Date: Sun, 07 Apr 2024 04:21:03 +0000
Message-ID: <301890.c2041304812@nixpkgs.nixlore.dev>
In-Reply-To: <301890@nixpkgs.nixlore.dev>
References: <301890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301890#issuecomment-2041304812
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before pushing and waiting for CI once more, I'd also verify with a method similar to the above that the `cargoHash` is correct - make it empty and calculate it again.
