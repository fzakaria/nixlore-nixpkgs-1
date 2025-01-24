From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_111{,-bin}: 1.11.2 -> 1.11.3
Date: Fri, 24 Jan 2025 13:41:48 +0000
Message-ID: <375930.c2612559120@nixpkgs.nixlore.dev>
In-Reply-To: <375930@nixpkgs.nixlore.dev>
References: <375930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375930#issuecomment-2612559120
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, for `julia.withPackages`:

* `julia` 2 failures out of the top 500 packages (both GPU/CUDA related)
* `julia-bin` 6 failures out of the top 500
