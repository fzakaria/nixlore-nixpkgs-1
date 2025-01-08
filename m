From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] image/images: Adapt remaining images to system.build.image & normalized filenames,
Date: Wed, 08 Jan 2025 07:06:40 +0000
Message-ID: <359345.c2576894992@nixpkgs.nixlore.dev>
In-Reply-To: <359345@nixpkgs.nixlore.dev>
References: <359345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359345#issuecomment-2576894992
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So either we revert this rename or someone needs to rethink the impacts around release workflows and adapt the scripts.  (and of course keeping compatibility with 24.11 where this rename doesn't happen)
