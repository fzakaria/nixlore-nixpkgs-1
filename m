From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: 2.5.4 -> 2.5.5
Date: Mon, 22 Apr 2024 17:59:58 +0000
Message-ID: <272452.c2070454332@nixpkgs.nixlore.dev>
In-Reply-To: <272452@nixpkgs.nixlore.dev>
References: <272452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272452#issuecomment-2070454332
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scheduling a backport. This change only includes an update of the internal syscall table which is necessary for https://github.com/NixOS/nix/issues/10585.
