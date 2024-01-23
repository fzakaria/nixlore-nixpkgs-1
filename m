From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Tue, 23 Jan 2024 12:58:07 +0000
Message-ID: <281001.c1906005112@nixpkgs.nixlore.dev>
In-Reply-To: <281001@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#issuecomment-1906005112
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IF everything can be configured via structured settings, why do we not remove the extraConfig (but with a proper mkRemovedOptionModule error)?
Then nixos-simple-mailserver can just adjust to use the structured settings.
