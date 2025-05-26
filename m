From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ranger: 1.9.3-unstable-2023-08-23 -> 1.9.4, update script, tag in src, rm with lib
Date: Mon, 26 May 2025 11:49:02 +0000
Message-ID: <368588.c2909454966@nixpkgs.nixlore.dev>
In-Reply-To: <368588@nixpkgs.nixlore.dev>
References: <368588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368588#issuecomment-2909454966
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.9.4 was released by another Ranger maintainer and I mistakenly expected them to have followed our standard process, cutting a release from master. They had been inactive for a significant amount of time and didn't feel confident cutting a release from master but felt a compatibility issue with a newer Python version was too important to ignore. So they released a single commit on top of the previous release.

The master branch actually has a fix for the same issue though. I would accept another PR that switches back to the master branch.
