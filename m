From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Wed, 22 Nov 2023 15:25:55 +0000
Message-ID: <268618.c1822983460@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1822983460
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried applying just the patch from here, and while it builds, I can't get the camera to output any signal.

I didn't try cherry-picking in https://github.com/NixOS/nixpkgs/compare/master...andresilva:nixpkgs:ipu6-updates in addition to the changes from here.
