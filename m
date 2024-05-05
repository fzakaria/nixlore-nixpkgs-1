From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-tss: 4.0.1 -> 4.1.0
Date: Sun, 05 May 2024 06:40:30 +0000
Message-ID: <307100.c2094653017@nixpkgs.nixlore.dev>
In-Reply-To: <307100@nixpkgs.nixlore.dev>
References: <307100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307100#issuecomment-2094653017
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks tpm2-pytss for some reason

So overall this PR looks like a "breaking change"?  Note that the 24.05 schedule doesn't allow to merge such changes currently (in general): https://github.com/NixOS/nixpkgs/issues/303285#issuecomment-2090324260
