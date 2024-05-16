From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JACK applications can no longer connect to pipewire with JACK support
Date: Thu, 16 May 2024 08:33:44 +0000
Message-ID: <265128.c2114488038@nixpkgs.nixlore.dev>
In-Reply-To: <265128@nixpkgs.nixlore.dev>
References: <265128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265128#issuecomment-2114488038
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pw-jack` is a wrapper that will LD_PRELOAD the pw-jack library. `$jack reaper` in a shell will likely just evaluate to `reaper`, unless you have something setting the `jack` environment variable.
