From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.12.0-3.24470.4 -> 4.13.0-3.24577.4
Date: Wed, 04 Dec 2024 13:51:48 +0000
Message-ID: <357963.c2517466705@nixpkgs.nixlore.dev>
In-Reply-To: <357963@nixpkgs.nixlore.dev>
References: <357963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357963#issuecomment-2517466705
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take a look at what I did here:

https://github.com/NixOS/nixpkgs/pull/361563/files#diff-a70a7b06dd87a3e3e5fb4233ac8418a17a8068b9ce926eb40674b28b3276d336R15

Instead of combining the SDKs, we use a single SDK and pull the packages in from the others.

This should fix the insecure warning without requiring the packages in the lock file.
