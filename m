From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vanilla cryptsetup doesn't have access to systemd-cryptsetup plugins (FIDO2, pkcs11, tpm2))
Date: Fri, 06 Feb 2026 01:46:41 +0000
Message-ID: <265366.c3857388314@nixpkgs.nixlore.dev>
In-Reply-To: <265366@nixpkgs.nixlore.dev>
References: <265366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265366#issuecomment-3857388314
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW，because this is done via RPATH only, systemd is not pulled into cryptsetup’s closure, and initrds without systemd are unaffected.

Oh, very good to know. If that's the case, I retract my suggestion (though I still want to check it for references just in case) since I think technically Nix may still detect the path in $out and add it?

In any case I'll check in more detail when the new PR is up 👍
