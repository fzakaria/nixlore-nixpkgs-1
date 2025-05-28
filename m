From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: 0.11.8 -> 0.12.2
Date: Wed, 28 May 2025 21:45:55 +0000
Message-ID: <409178.rc2112806002@nixpkgs.nixlore.dev>
In-Reply-To: <409178.rc2112794694@nixpkgs.nixlore.dev>
References: <409178@nixpkgs.nixlore.dev> <409178.rc2112794694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409178#discussion_r2112806002
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix

See https://github.com/NixOS/nixpkgs/pull/409178#issuecomment-2913553532 - we have to create a mechanism to support that. Currently in 0.x users will have to check themselves before upgrading.
