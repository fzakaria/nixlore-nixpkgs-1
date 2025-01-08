From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] image/images: Adapt remaining images to system.build.image & normalized filenames,
Date: Wed, 08 Jan 2025 07:04:46 +0000
Message-ID: <359345.c2576892449@nixpkgs.nixlore.dev>
In-Reply-To: <359345@nixpkgs.nixlore.dev>
References: <359345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359345#issuecomment-2576892449
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that the normalization of file names broke the `nixos-unstable` channel.

At a quick glance we copy the files while keeping their names.  So now they clash in the output and the script detects something is wrong and channel update fails.  Here's a previous release directory example: https://releases.nixos.org/nixos/unstable/nixos-25.05beta733374.8f3e1f807051
