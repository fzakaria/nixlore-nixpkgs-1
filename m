From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] haskellPackages: another round of mass-rebuilds
Date: Wed, 19 Jun 2024 09:44:30 +0000
Message-ID: <318363.c2178235918@nixpkgs.nixlore.dev>
In-Reply-To: <318363@nixpkgs.nixlore.dev>
References: <318363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318363#issuecomment-2178235918
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think building ghcjs-base simply makes no sense on these plattforms does it?
Is that a result of removing the ` = null` overrides from configuration-common?
