From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eg25-manager: init at 0.4.6
Date: Sat, 27 Jul 2024 00:24:55 +0000
Message-ID: <330260.c2253673476@nixpkgs.nixlore.dev>
In-Reply-To: <330260@nixpkgs.nixlore.dev>
References: <330260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330260#issuecomment-2253673476
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, note that Mobile NixOS is not fully compatible with NixOS. It uses an experimental kernel-builder that is incompatible with NixOS modules enabling kernel-features, <https://github.com/mobile-nixos/mobile-nixos/issues/715>. It is even incompatible with NixOS defaults since the latest release. There are good reasons to use NixOS on a mobile device without using Mobile NixOS.

I agree with moving this out of Mobile NixOS, but I wonder whether Nixpkgs or `nixos-hardware` is more appropriate for this. I am not advocating either way. What is the precedent?
