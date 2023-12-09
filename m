From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [24.05] linux_testing_bcachefs: fully deprecate in favor of 'linux_testing'
Date: Sat, 09 Dec 2023 00:56:57 +0000
Message-ID: <268394.c1848022450@nixpkgs.nixlore.dev>
In-Reply-To: <268394@nixpkgs.nixlore.dev>
References: <268394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268394#issuecomment-1848022450
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a bcachefs bug, latest master has a bunch of fixes that might resolve this, checkout my nixos-config repo for an override, just update the script to use kents master, tools building is broken tho so maybe ignore that for now.
