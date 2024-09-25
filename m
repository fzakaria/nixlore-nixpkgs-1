From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvswitch: 3.4.0 breaks mandb build in NixOS
Date: Wed, 25 Sep 2024 14:47:05 +0000
Message-ID: <343687.c2374311479@nixpkgs.nixlore.dev>
In-Reply-To: <343687@nixpkgs.nixlore.dev>
References: <343687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343687#issuecomment-2374311479
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I don't know what happened either. Everything seems to work again after I override the parameter `kernel` to `null`. Meanwhile I noticed another potential issue during testing. The `--with-linux` has been deprecated 4 years ago in https://github.com/openvswitch/ovs/commit/24ce0afe4a2a6e16e45e715d891751cfdc49e646 , which still used here and caused unnecessary rebuild.
