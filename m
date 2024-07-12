From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn: cgroupsv2 by default
Date: Fri, 12 Jul 2024 15:07:12 +0000
Message-ID: <321935.c2225791411@nixpkgs.nixlore.dev>
In-Reply-To: <321935@nixpkgs.nixlore.dev>
References: <321935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321935#issuecomment-2225791411
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following https://github.com/NixOS/nixpkgs/pull/321935#issuecomment-2212503606, this is applying the same mechanism already present in NixOS containers. Any further patch to get the detection done more reliably applies to both places. No need to hold this PR back.
