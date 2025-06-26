From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Thu, 26 Jun 2025 14:43:18 +0000
Message-ID: <409005.c3008747591@nixpkgs.nixlore.dev>
In-Reply-To: <409005@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#issuecomment-3008747591
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know whether hard-coding the libGL path or adding the libGL path to LD_LIBRARY_PATH is better. But applying [this](https://github.com/NixOS/nixpkgs/issues/382233#issuecomment-2888150127), I successfully solved the problem of the Windows 7 guest being unable to open Aero.
