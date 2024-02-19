From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "python311Packages.asn1crypto: 1.5.1 -> 1.5.1-unstable-2023.11.03"
Date: Mon, 19 Feb 2024 21:46:42 +0000
Message-ID: <288221.c1953193760@nixpkgs.nixlore.dev>
In-Reply-To: <288221@nixpkgs.nixlore.dev>
References: <288221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288221#issuecomment-1953193760
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So an easy fix for now would be to disable asn1crypto's tests for Python >= 3.12, at least inside the home-assistant package.
