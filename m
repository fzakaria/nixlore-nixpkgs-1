From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Fri, 28 Nov 2025 05:43:16 +0000
Message-ID: <415884.c3587990463@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3587990463
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In additional news, I've started on the program module for bazaar here https://github.com/normalcea/nixpkgs/tree/bazaar-init-module

I'll have to test it first before submitting it as a proposal, but it's a proof of concept for now.

Main things:
- Configuration of content paths are hard-coded, so it costs a rebuild for the setting to change. This should be worked with upstream to allow for dynamically reading configuration files.
- The content paths themselves are string paths to YAML files that embed formats like CSS, so they don't lend themselves to easy translation into Nix.

### Resources:
Bazzite's bazaar spec:
- https://copr-dist-git.fedorainfracloud.org/packages/ublue-os/packages/bazaar.git/tree/bazaar.spec

Bazzite's content files for reference:
-  https://github.com/ublue-os/bazzite/tree/main/system_files/desktop/shared/usr/share/ublue-os/bazaar
