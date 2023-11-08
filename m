From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{crypton,SHA}: disable tests on aarch32
Date: Wed, 08 Nov 2023 19:00:31 +0000
Message-ID: <266213.c1802479069@nixpkgs.nixlore.dev>
In-Reply-To: <266213@nixpkgs.nixlore.dev>
References: <266213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266213#issuecomment-1802479069
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like shellcheck-minimal isn't affected, there's no need for this change
