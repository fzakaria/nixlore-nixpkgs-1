From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: hardening flags, package option, dataDir option
Date: Sun, 17 Mar 2024 16:37:56 +0000
Message-ID: <293830.c2002533136@nixpkgs.nixlore.dev>
In-Reply-To: <293830@nixpkgs.nixlore.dev>
References: <293830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293830#issuecomment-2002533136
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've asked some people on NixOS discord for help regarding that default option for database and made according changes. Unfortunately there is a duplicity now since the default value of settings is copied in both default and defaultText. But cannot find out any better solution that would explain the default value best way.
