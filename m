From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_rssh support
Date: Wed, 28 Aug 2024 21:15:21 +0000
Message-ID: <336609.c2316264809@nixpkgs.nixlore.dev>
In-Reply-To: <336609@nixpkgs.nixlore.dev>
References: <336609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336609#issuecomment-2316264809
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should handle the `pam_rssh` update in a separate PR. It is not necessary for the NixOS module addition. The option descriptions will need to be edited accordingly, of course. For reference, there is already an upstream PR for updating dependencies (https://github.com/z4yx/pam_rssh/pull/20) and it looks like the update is non-trivial.
