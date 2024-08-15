From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage0-posix: move to top-level
Date: Thu, 15 Aug 2024 14:31:50 +0000
Message-ID: <322422.c2291400024@nixpkgs.nixlore.dev>
In-Reply-To: <322422@nixpkgs.nixlore.dev>
References: <322422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322422#issuecomment-2291400024
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that was original idea for this change - not move code but expose separate packages built with stdenv (and possibly add some hints that the actual bootstrap works differently).
