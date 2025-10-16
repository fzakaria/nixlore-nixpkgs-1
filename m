From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 16 Oct 2025 15:52:07 +0000
Message-ID: <421125.c3411547609@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3411547609
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would advise caution regarding those performance numbers – I suspect this is an apples‐to‐oranges thing caused by https://github.com/NixOS/nixpkgs/pull/451926. I’ve reported this to @wolfgangwalther. If there were performance issues before, I would recommend holding off until the CI issue is fixed so that the correct numbers can be checked.
