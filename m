From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: add option `hardware.enableAllHardware`
Date: Thu, 12 Dec 2024 09:13:52 +0000
Message-ID: <364479.r2498475578@nixpkgs.nixlore.dev>
In-Reply-To: <364479@nixpkgs.nixlore.dev>
References: <364479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364479#pullrequestreview-2498475578
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This would currently force everyone that sets `hardware.enableRedistributableFirmware` to true to switch over to using `lib.mkForce`, just setting the options when the module is enabled would be better.
