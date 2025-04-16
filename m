From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.gcp-storage-emulator: unbreak build
Date: Wed, 16 Apr 2025 08:17:44 +0000
Message-ID: <399106.c2808778046@nixpkgs.nixlore.dev>
In-Reply-To: <399106@nixpkgs.nixlore.dev>
References: <399106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399106#issuecomment-2808778046
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drupol LMAO, also fixed it on my side: #399114 Do you think we should use `pytestFlagsArray`, or perhaps using a more standard `disabledTests` is better?

It is not possible to use `disabledTests` when this is a test in a class, at least, I couldn't find a way.
