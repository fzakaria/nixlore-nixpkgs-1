From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: support cross compilation
Date: Fri, 08 Dec 2023 11:52:00 +0000
Message-ID: <269169.c1847047674@nixpkgs.nixlore.dev>
In-Reply-To: <269169@nixpkgs.nixlore.dev>
References: <269169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269169#issuecomment-1847047674
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does that actually work? Since the makefile does an unconditional set `=` rather than providing a default with `?=`
