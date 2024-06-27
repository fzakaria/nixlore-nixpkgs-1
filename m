From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysdig: 0.37.1 -> 0.38.0
Date: Thu, 27 Jun 2024 19:33:18 +0000
Message-ID: <321770.c2195523331@nixpkgs.nixlore.dev>
In-Reply-To: <321770@nixpkgs.nixlore.dev>
References: <321770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321770#issuecomment-2195523331
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bpftool or bpftools ?

from package-search it should be tools - not sure why it even built with tool :D

Updated and also reformatted the derivation for better readability with nixfmt-rfc-style in a separate commit.
