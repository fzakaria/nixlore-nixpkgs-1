From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Thu, 07 Dec 2023 14:04:11 +0000
Message-ID: <268618.c1845399830@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1845399830
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a script to test the webcam: https://gist.github.com/andresilva/b019cedbc1f78f34f3537c9d95869639
The only assumption the script makes is that the ipu6 module is enabled (more details [here](https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1845515922)).
