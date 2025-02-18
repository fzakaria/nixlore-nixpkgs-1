From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add nix.settings.extra-system-features
Date: Tue, 18 Feb 2025 08:13:09 +0000
Message-ID: <382766.c2664893675@nixpkgs.nixlore.dev>
In-Reply-To: <382766@nixpkgs.nixlore.dev>
References: <382766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382766#issuecomment-2664893675
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d your intent from the pull request doesn't seem to match up with the change you did:

> Assign default for option system-features at the common place. It allows use to re-use the default value in cause of setting the option.

The former behavior merged existing system-features but now this no longer the case.
