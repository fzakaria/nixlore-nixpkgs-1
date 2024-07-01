From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ec2-data: skip unrecognized keys in print-host-keys
Date: Mon, 01 Jul 2024 21:34:53 +0000
Message-ID: <322282.c2201113007@nixpkgs.nixlore.dev>
In-Reply-To: <322282@nixpkgs.nixlore.dev>
References: <322282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322282#issuecomment-2201113007
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @arianvp, I agree it isn't ideal but I hesitate to a) outright fail a unit on older systems, b) perform any data destruction or c) silently skip failures. So this seemed like the least-bad option. :slightly_smiling_face:
