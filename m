From: "kahlstrm" <kahlstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsoft-identity-broker: fix runtime link errors, add sensible JVM memory & GC-options
Date: Wed, 11 Jun 2025 08:06:02 +0000
Message-ID: <413017.c2961648129@nixpkgs.nixlore.dev>
In-Reply-To: <413017@nixpkgs.nixlore.dev>
References: <413017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413017#issuecomment-2961648129
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you can merge this without `-Djava.net.useSystemProxies=true`

I don't have merge rights, but I can add it as well, shouldn't hurt me as I don't have proxies configured in GNOME
