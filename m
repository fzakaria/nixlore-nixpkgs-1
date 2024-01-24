From: "qdlmcfresh" <qdlmcfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-2-tod1-elan: init at 0.0.8
Date: Wed, 24 Jan 2024 18:25:43 +0000
Message-ID: <264410.c1908692089@nixpkgs.nixlore.dev>
In-Reply-To: <264410@nixpkgs.nixlore.dev>
References: <264410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264410#issuecomment-1908692089
X-GitHub-Login: qdlmcfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! Did you test and make sure it works? I've bought a elan 04f3:0c4b and it prompts `enroll retry scan` forever and fprintd log has `[efd_check_ac_noise_result] efd_get_finger return -8`. I'm also doubting if `libfprint2-tod1-*` can be used together with libfprint-1.

Yes using it daily on my thinkbook.

Relevant part of my config: https://github.com/qdlmcfresh/nixos-home/blob/main/hosts%2Fthinkbook14%2Fdefault.nix#L56
