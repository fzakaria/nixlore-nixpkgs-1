From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: regression bcachefs cannot be used with /dev/disk/by-* anymore
Date: Thu, 23 Nov 2023 01:16:12 +0000
Message-ID: <268123.c1823715876@nixpkgs.nixlore.dev>
In-Reply-To: <268123@nixpkgs.nixlore.dev>
References: <268123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268123#issuecomment-1823715876
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura we should cover common use cases, IMHO symlinks should just work see the PR attached.
