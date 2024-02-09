From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix hardcoded modules path
Date: Fri, 09 Feb 2024 19:32:50 +0000
Message-ID: <286985.c1936491167@nixpkgs.nixlore.dev>
In-Reply-To: <286985@nixpkgs.nixlore.dev>
References: <286985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286985#issuecomment-1936491167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is incompatible with that – it would indiscriminately patch out the NixOS path from the other PR.

That’s one of the reasons why explicit patches are better than `substitute` functions.
