From: "wgordon17" <wgordon17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove comment referencing missing script
Date: Tue, 13 May 2025 16:40:44 +0000
Message-ID: <406773.c2877251146@nixpkgs.nixlore.dev>
In-Reply-To: <406773@nixpkgs.nixlore.dev>
References: <406773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406773#issuecomment-2877251146
X-GitHub-Login: wgordon17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, thank you!

The script `maintainers/scripts/check-maintainers-sorted.nix` has been removed (at some point), however is still being referenced in the `maintainers-list.nix` file in a comment. This PR just cleans up the comment to prevent any confusion in the future.
