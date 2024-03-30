From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Sat, 30 Mar 2024 05:24:24 +0000
Message-ID: <300028.c2027923400@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027923400
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing prevents you from following `staging-next` for example, if you want to rebuild stuff yourselves.

As for mechanisms that avoid rebuilds, there is NixOS option `system.replaceRuntimeDependencies`.  I believe it's not commonly used by people; I'd say it's a bit cumbersome.  With critical vulnerabilities you can sometimes find people posting snippets how they use it for that particular case.
