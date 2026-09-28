From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: Add xcodebuild to darwin build input.
Date: Mon, 28 Sep 2026 04:35:15 +0000
Message-ID: <340138.c5863455426@nixpkgs.nixlore.dev>
In-Reply-To: <340138@nixpkgs.nixlore.dev>
References: <340138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340138#issuecomment-5863455426
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build works in Darwin:

- https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05-darwin/bitwarden-cli.aarch64-darwin
- https://hydra.nixos.org/job/nixpkgs/unstable/bitwarden-cli.aarch64-darwin

See #339576 / #448577
