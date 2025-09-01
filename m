From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Mon, 01 Sep 2025 23:56:26 +0000
Message-ID: <414522.c3243420400@nixpkgs.nixlore.dev>
In-Reply-To: <414522@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#issuecomment-3243420400
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin build error:
```
inngest-ui-pnpm-deps> fixupPhase completed in 1 minutes 17 seconds
error: hash mismatch in fixed-output derivation '/nix/store/r6aarx46qddj8pf0v98x1mg9rzcax3yr-inngest-ui-pnpm-deps.drv':
         specified: sha256-wBljTZUrq673QEJWakfm85ikVgxtBgimzWlQxxacOXM=
            got:    sha256-e5kYYovA0aVzg/Qg9NUOXPYmSMo6v9lCM5ibcW8nfWQ=
```
