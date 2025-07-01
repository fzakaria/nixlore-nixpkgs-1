From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Tue, 01 Jul 2025 12:06:05 +0000
Message-ID: <420888.c3023709750@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3023709750
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My first pass for branding via `nixos-icons`

Can we just include the `customLogo` code from `nixos-apple-silicon` for now? People might want to use their own logo, we can add a NixOS-specific branding later, and it can just reuse that mechanism.
