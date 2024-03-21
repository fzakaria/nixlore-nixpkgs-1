From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofimoji: 6.1.0 -> 6.2.0
Date: Thu, 21 Mar 2024 00:31:03 +0000
Message-ID: <270460.c2010967960@nixpkgs.nixlore.dev>
In-Reply-To: <270460@nixpkgs.nixlore.dev>
References: <270460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270460#issuecomment-2010967960
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed the `with lib;` from the optionals, however I left it in for `meta`, because that's a pretty common thing to do.
