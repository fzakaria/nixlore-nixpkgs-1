From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/parsedmarc: Fix build and runtime
Date: Thu, 28 Mar 2024 19:28:48 +0000
Message-ID: <280940.c2025952102@nixpkgs.nixlore.dev>
In-Reply-To: <280940@nixpkgs.nixlore.dev>
References: <280940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280940#issuecomment-2025952102
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation! I got kinda fooled by all tests passing (since we're not testing anything msgraph this makes sense tho) :/

Do you have any concerns regarding the changes introduced in #283337 (especially edf24111e45a1cc110fae47b9a8905b67e0983d7)? If not, I'd use them here too.
