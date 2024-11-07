From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-24.05 iteration 6 - 2024-11-01
Date: Thu, 07 Nov 2024 06:54:36 +0000
Message-ID: <352800.c2461458132@nixpkgs.nixlore.dev>
In-Reply-To: <352800@nixpkgs.nixlore.dev>
References: <352800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352800#issuecomment-2461458132
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's consider this one Linux-only.
    
That is, we merge even though we have few darwin binaries and temporarily disable the `nixpkgs-24.05-darwin` jobset.  And we'll catch up on the next 24.05 iteration which surely must come anyway, given that we promise maintenance (at least) until the end of 2024.

I think this wouldn't be the first time to do such a thing.
