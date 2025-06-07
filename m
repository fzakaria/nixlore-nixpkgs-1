From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/roundcube: error change maxAttachmentSize
Date: Sat, 07 Jun 2025 10:26:39 +0000
Message-ID: <409665.c2952299168@nixpkgs.nixlore.dev>
In-Reply-To: <409665@nixpkgs.nixlore.dev>
References: <409665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409665#issuecomment-2952299168
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possible approach would be to work with `builtins.ceil`, however we'll need minver to be Nix 2.4 for that.
