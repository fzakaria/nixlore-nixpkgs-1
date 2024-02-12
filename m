From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.5.1 -> 0.5.3, build from source
Date: Mon, 12 Feb 2024 14:58:53 +0000
Message-ID: <288210.c1938839453@nixpkgs.nixlore.dev>
In-Reply-To: <288210@nixpkgs.nixlore.dev>
References: <288210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288210#issuecomment-1938839453
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks nice! So we would need mpris-service packaged? #288274

No, we'd need to add another expression that runs `buildNpmPackage` on the subdirectory.
