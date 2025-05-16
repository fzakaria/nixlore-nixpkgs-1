From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chickenPackages.chickenEggs: meta.homepage is unreachable
Date: Fri, 16 May 2025 15:25:50 +0000
Message-ID: <407648.c2887044946@nixpkgs.nixlore.dev>
In-Reply-To: <407648@nixpkgs.nixlore.dev>
References: <407648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407648#issuecomment-2887044946
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The endpoint used for updating the packages,
(https://code.call-cc.org/cgi-bin/gitweb.cgi?p=eggs-5-latest.git;a=snapshot;h=master;sf=tgz)
is also unreachable, but in https://github.com/NixOS/nixpkgs/pull/403258 the package set was updated seemingly without encountering issues with the endpoint.
Maybe I'm just missing something.
