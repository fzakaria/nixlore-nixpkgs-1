From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Wed, 02 Apr 2025 09:33:16 +0000
Message-ID: <347605.c2771989488@nixpkgs.nixlore.dev>
In-Reply-To: <347605@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#issuecomment-2771989488
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens to remotes that are unmanaged/no longer defined in config?

I was just working on that and now it will remove the unmanaged remote if option `removeUnmanagedRemotes` is set to true.
