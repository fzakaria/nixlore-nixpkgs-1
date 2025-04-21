From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: patch out advertisement in --help message
Date: Mon, 21 Apr 2025 14:42:56 +0000
Message-ID: <400183.c2818622588@nixpkgs.nixlore.dev>
In-Reply-To: <400183@nixpkgs.nixlore.dev>
References: <400183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400183#issuecomment-2818622588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to balance the amount of changes we do to upstream software.

I think it matters a lot how intrusive something is. I am way more inclined to remove features around tracking or that actively impact the user experience in a bad way but probably the choice of software should be reconsidered first.  I would probably do the same and add a hint to my software if they work well together and wouldn't be so happy if distros would patch it out.

This is a purely cosmetic patch as some other bigger patches are required for the software to work or compile at all. I think the general idea is always to keep patching to a minimum while making the software work on nixos and also apply bug fixes where needed.

dotlamba requested my review on this PR, hence I gave it. Please discuss the granularities with him.
