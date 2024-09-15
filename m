From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs root snapshot not found after updating to zfs 2.2.6
Date: Sun, 15 Sep 2024 14:32:57 +0000
Message-ID: <341542.c2351619573@nixpkgs.nixlore.dev>
In-Reply-To: <341542@nixpkgs.nixlore.dev>
References: <341542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341542#issuecomment-2351619573
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I believe that’s a totally separate issue. There was an LVM package update that may be relevant, but LVM causes a near-mass-rebuild so testing a revert would take some time to build.
