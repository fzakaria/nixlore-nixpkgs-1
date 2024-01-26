From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: fix links to directories
Date: Fri, 26 Jan 2024 21:54:15 +0000
Message-ID: <283110.c1912745504@nixpkgs.nixlore.dev>
In-Reply-To: <283110@nixpkgs.nixlore.dev>
References: <283110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283110#issuecomment-1912745504
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo Your overlay is actually not correct since this PR changes `compressFirmwareXz` that is used by the NixOS module merging the firmware packages and not `linux-firmware` itself.

Merging now myself since this PR got the approval of the derivation's author.
