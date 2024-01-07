From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] wamr: 1.2.3 -> 1.3.0
Date: Sun, 07 Jan 2024 10:33:39 +0000
Message-ID: <274072.c1880019379@nixpkgs.nixlore.dev>
In-Reply-To: <274072@nixpkgs.nixlore.dev>
References: <274072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274072#issuecomment-1880019379
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All things considered, I'd go ahead and merge this backport. We are not installing headers on this derivation, so breaking changes related to the API are a non-issue for us.
