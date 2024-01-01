From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: put tests into passthru
Date: Mon, 01 Jan 2024 15:11:38 +0000
Message-ID: <277579.c1873365220@nixpkgs.nixlore.dev>
In-Reply-To: <277579@nixpkgs.nixlore.dev>
References: <277579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277579#issuecomment-1873365220
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggest using the `finalAttrs`/`finalPackage` pattern instead of taking `openssh` as an argument. This will ensure you're testing the exact variant you think you're testing.
