From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 530.41.03 -> 545.29.02
Date: Sun, 05 Nov 2023 12:00:51 +0000
Message-ID: <264614.c1793716798@nixpkgs.nixlore.dev>
In-Reply-To: <264614@nixpkgs.nixlore.dev>
References: <264614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264614#issuecomment-1793716798
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are reports on other distributions as well: https://forum.endeavouros.com/t/unable-to-change-brightness/47490

@ICE-GB Could you check what `/dev/nvidia*` exist on your machine, since those other reports seem to use the broken udev rules.
