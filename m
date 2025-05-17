From: "foresense" <foresense@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwig-studio: 5.3.5 -> 5.3.8
Date: Sat, 17 May 2025 12:23:24 +0000
Message-ID: <403389.c2888358118@nixpkgs.nixlore.dev>
In-Reply-To: <403389@nixpkgs.nixlore.dev>
References: <403389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403389#issuecomment-2888358118
X-GitHub-Login: foresense
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bitwig has a new dependency for lcms, hard crashes occur when you enter the Packages page, log complains about missing liblcms2. Fixed it by adding it to buildInputs.
