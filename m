From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix cross build for various python packages
Date: Wed, 01 Jan 2025 20:53:56 +0000
Message-ID: <369631.c2567143091@nixpkgs.nixlore.dev>
In-Reply-To: <369631@nixpkgs.nixlore.dev>
References: <369631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369631#issuecomment-2567143091
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause of the excessive memory usage for cross python is known, but I have no idea how to resolve this.
https://github.com/NixOS/nixpkgs/issues/338231#issuecomment-2344490553
