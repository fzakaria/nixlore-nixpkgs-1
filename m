From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading the kernel wipes sudo and su pam.d files
Date: Mon, 27 Nov 2023 20:14:44 +0000
Message-ID: <270373.c1828514928@nixpkgs.nixlore.dev>
In-Reply-To: <270373@nixpkgs.nixlore.dev>
References: <270373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270373#issuecomment-1828514928
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/etc` should not be modified manually. It's expected that any change to it will be overwritten by the next `nixos-rebuild`.
