From: "LilleAila" <LilleAila@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-scratch: init at 0.2.1
Date: Sun, 18 Aug 2024 17:23:06 +0000
Message-ID: <328416.c2295332316@nixpkgs.nixlore.dev>
In-Reply-To: <328416@nixpkgs.nixlore.dev>
References: <328416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328416#issuecomment-2295332316
X-GitHub-Login: LilleAila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/k23vhv4hz7p3qv3smg6m4j7inx9rd807-source.drv':
>          specified: sha256-wfwCg51Pfj4IGqOYK2Y/4If7PzZv9JHXewVWQDgbPko=
>             got:    sha256-1N/33XtkEWamgQYNDyZgSSaaGD+2HtbseEpQgrAz3CU=
> ```

Don't know how that happened, but it should be fixed now
