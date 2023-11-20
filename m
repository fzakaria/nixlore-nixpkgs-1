From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: add zlib to checkInputs on Darwin
Date: Mon, 20 Nov 2023 20:14:43 +0000
Message-ID: <268563.c1819735591@nixpkgs.nixlore.dev>
In-Reply-To: <268563@nixpkgs.nixlore.dev>
References: <268563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268563#issuecomment-1819735591
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error occurrs while compiling the test runner, so it's not a dependency of the application itself. I also confirmed the resulting binary runs without problems.
