From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.27.2 -> 1.27.4
Date: Wed, 13 Mar 2024 13:24:02 +0000
Message-ID: <293427.c1994399104@nixpkgs.nixlore.dev>
In-Reply-To: <293427@nixpkgs.nixlore.dev>
References: <293427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293427#issuecomment-1994399104
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this seems fine locally on aarch64-darwin (x86_64-darwin also builds).

Looks like the passthru tests are all that is failing in ofborg and they are nixosTests which won't build darwin (right? -- https://github.com/NixOS/nixpkgs/issues/294725)
