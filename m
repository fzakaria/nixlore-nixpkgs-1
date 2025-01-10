From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not a Btrfs subvolume. It's a Bind Mount. nixos-generate-config.pl gets it wrong.
Date: Fri, 10 Jan 2025 07:29:55 +0000
Message-ID: <372559.c2581959099@nixpkgs.nixlore.dev>
In-Reply-To: <372559@nixpkgs.nixlore.dev>
References: <372559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372559#issuecomment-2581959099
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having a bind mounted /nix or /boot directory causes rebuild to fail.

Do you manually bind mount /nix or /boot in the installer? If so, why?

(When I started using NixOS there was this idea that nixos-generate-config should/could be re-run to update after hardware changes, but IME that never worked; it generated fileSystems config that I didn't want in hardware-configuration.nix. So I never run it outside of the installer environment. And in the installer environment the mounts are much simpler / well known.)
