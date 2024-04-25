From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.8.4 -> 3.8.5
Date: Thu, 25 Apr 2024 08:55:12 +0000
Message-ID: <306637.c2076696157@nixpkgs.nixlore.dev>
In-Reply-To: <306637@nixpkgs.nixlore.dev>
References: <306637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306637#issuecomment-2076696157
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This part should most likely get removed:
> 
> ```nix
> # Can be removed with 3.8.5+.
> ```

Good point! Dropped. `pkgsStatic.gnutls` still builds successfully.
