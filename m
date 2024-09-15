From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs root snapshot not found after updating to zfs 2.2.6
Date: Sun, 15 Sep 2024 00:18:29 +0000
Message-ID: <341542.c2351240741@nixpkgs.nixlore.dev>
In-Reply-To: <341542@nixpkgs.nixlore.dev>
References: <341542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341542#issuecomment-2351240741
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn’t appear to be related to the ZFS upgrade, as it still occurs when reverting to 2.2.5. I can repro this, but I’m trying to make a VM test repro so I can iterate and bisect without having to deal with real hardware.
