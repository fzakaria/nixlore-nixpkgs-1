From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 23 Jun 2025 03:09:36 +0000
Message-ID: <416840.rc2160639112@nixpkgs.nixlore.dev>
In-Reply-To: <416840.patch.7f52135a59b6@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.patch.7f52135a59b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2160639112
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix

Don't we want to remove `extraConfig`?
