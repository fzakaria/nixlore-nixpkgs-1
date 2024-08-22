From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus 6.4.0 can't find skopeo
Date: Thu, 22 Aug 2024 23:01:51 +0000
Message-ID: <336613.c2305888060@nixpkgs.nixlore.dev>
In-Reply-To: <336613@nixpkgs.nixlore.dev>
References: <336613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336613#issuecomment-2305888060
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.4 isn't available on stable release, and thus 24.05 has not received the necessary module updates. Stable users are highly encouraged to stay on the default LTS. For now if you want the latest releases you'll want to use unstable.

https://github.com/NixOS/nixpkgs/blob/28922c4421b4a8d8f583913607da4f6db59e65a2/nixos/modules/virtualisation/incus.nix#L59
