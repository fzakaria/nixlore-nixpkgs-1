From: "Hobr" <Hobr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> feature_11
Date: Wed, 29 May 2024 08:43:09 +0000
Message-ID: <304476.c2136870377@nixpkgs.nixlore.dev>
In-Reply-To: <304476@nixpkgs.nixlore.dev>
References: <304476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304476#issuecomment-2136870377
X-GitHub-Login: Hobr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the software's MacOS IME input function depends on wxWidgets's private objects, so now it will also build wxWidgets for linking the obj in Darwin.
