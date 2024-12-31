From: "not-my-profile" <not-my-profile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: introduce rootUser and rootPasswordFile options
Date: Tue, 31 Dec 2024 13:42:13 +0000
Message-ID: <369507.c2566464991@nixpkgs.nixlore.dev>
In-Reply-To: <369507@nixpkgs.nixlore.dev>
References: <369507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369507#issuecomment-2566464991
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if we remove the options we should turn the warnings into errors though, right? Because at that point it's effectively specifying an unknown option for which Nix issues errors. The manual errors would just serve a better UX to directly point the users to the new options. And then I think we should also specify `visible = false` for the no longer supported options, so that they don't show up on https://search.nixos.org/options.
