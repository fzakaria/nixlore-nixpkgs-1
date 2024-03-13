From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] bear: fix
Date: Wed, 13 Mar 2024 15:58:16 +0000
Message-ID: <291814.c1994776913@nixpkgs.nixlore.dev>
In-Reply-To: <291814@nixpkgs.nixlore.dev>
References: <291814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291814#issuecomment-1994776913
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't figure out how to disable those tests. I think they're a red herring. The underlying binary does work on darwin (or at least, I've been using it on darwin from master nixpkgs even though those tests fail on darwin)
