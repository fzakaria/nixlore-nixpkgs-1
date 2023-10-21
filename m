From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Sat, 21 Oct 2023 08:22:36 +0000
Message-ID: <261857.c1773716116@nixpkgs.nixlore.dev>
In-Reply-To: <261857@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#issuecomment-1773716116
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now the interesting thing is - what about having all the things - `sdImage`, PXE, virtualization, deployment tools (nixops, Nixus, morph) integrated.. I've had this idea couple years ago - describe all your systems within one configuration and specify what backends you want for them. This would allow us to describe a system once and have all these goods available as simple knobs.

Realized that this can be probably already done by passing `nixosConfigurations` from flakes around. 

EDIT: not quite!
