From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UKI direct boot
Date: Thu, 12 Sep 2024 10:51:59 +0000
Message-ID: <341357.c2345965468@nixpkgs.nixlore.dev>
In-Reply-To: <341357@nixpkgs.nixlore.dev>
References: <341357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341357#issuecomment-2345965468
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The kernel requires the init= argument pointing to the required system generation.

UKIs can contain cmdline too and are the only used cmdline when secureboot is on

Huge amounts of generations would waste lots of space tho but it would still be possible to do
