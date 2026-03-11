From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] OneAPI Packages
Date: Wed, 11 Mar 2026 03:40:28 +0000
Message-ID: <367722.c4036018878@nixpkgs.nixlore.dev>
In-Reply-To: <367722@nixpkgs.nixlore.dev>
References: <367722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367722#issuecomment-4036018878
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Base/HPC Toolkit got merged recently it seems: https://github.com/NixOS/nixpkgs/pull/448561

No wrapping for the compiler at the moment, see comments on https://github.com/NixOS/nixpkgs/pull/424900 for potential workarounds

Gonna see if I can wrangle `wrapCC` a bit for `icpx`
