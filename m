From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: allow building in sandbox on darwin
Date: Sat, 13 Jul 2024 04:09:28 +0000
Message-ID: <326653.c2226763619@nixpkgs.nixlore.dev>
In-Reply-To: <326653@nixpkgs.nixlore.dev>
References: <326653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326653#issuecomment-2226763619
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/326380#issuecomment-2226758914. This PR seems fine to me, although `$TMPDIR` is more Unixly‐correct.
