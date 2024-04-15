From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Mon, 15 Apr 2024 16:30:44 +0000
Message-ID: <287611.c2057281533@nixpkgs.nixlore.dev>
In-Reply-To: <287611@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#issuecomment-2057281533
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the VM tests now fail (run `nix build -Lf nixos/tests/kerberos`)
