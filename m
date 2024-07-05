From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: merge into single file
Date: Fri, 05 Jul 2024 09:27:05 +0000
Message-ID: <317845.c2210530092@nixpkgs.nixlore.dev>
In-Reply-To: <317845@nixpkgs.nixlore.dev>
References: <317845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317845#issuecomment-2210530092
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think we could use the existing LDC package to bootstrap it?

I haven't thought of that. Do you think LDC is simpler to bootstrap from source than DMD?

GDC would probably be easiest to bootstrap from source, as it was the longest running pure-C++ implementation of D.
