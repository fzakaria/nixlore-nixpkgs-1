From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: remove enum-compat
Date: Thu, 24 Oct 2024 10:23:32 +0000
Message-ID: <350778.c2434887729@nixpkgs.nixlore.dev>
In-Reply-To: <350778@nixpkgs.nixlore.dev>
References: <350778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350778#issuecomment-2434887729
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86-64 with an HP LaserJet 1000, after cherry-picking the commit on top of [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/2768c7d042a37de65bb1b5b3268fc987e534c49d): loads firmware into printer as soon as printer is connected via USB, prints beautiful test page.  I approve!
