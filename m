From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola-voices: extract from mbrola, allow language selection
Date: Wed, 24 Jul 2024 15:55:19 +0000
Message-ID: <329650.c2248369070@nixpkgs.nixlore.dev>
In-Reply-To: <329650@nixpkgs.nixlore.dev>
References: <329650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329650#issuecomment-2248369070
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that piece of code doesn't work as intended?  Maybe because of the self-reference.  I still see this in the default closure
```
/nix/store/8ja11xcr6dbvh1bfc0p3ny79jdwwgvmg-mbrola-voices-0-unstable-2020-03-30
```
