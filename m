From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus: 6.4.0 -> 6.5.0
Date: Sat, 07 Sep 2024 13:54:27 +0000
Message-ID: <340150.c2335194629@nixpkgs.nixlore.dev>
In-Reply-To: <340150@nixpkgs.nixlore.dev>
References: <340150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340150#issuecomment-2335194629
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.5 appears to be broken with qemu 9.1. There are a couple merged fixes, which I've applied locally to test, but now it's failing on kvm detection. stgraber rolled the zabbly packages back to qemu 9.0.x, which isn't a good sign.
