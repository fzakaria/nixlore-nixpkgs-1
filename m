From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators.toPlist: escape XML syntax in strings & keys
Date: Sat, 16 Nov 2024 16:00:08 +0000
Message-ID: <356502.c2480629450@nixpkgs.nixlore.dev>
In-Reply-To: <356502@nixpkgs.nixlore.dev>
References: <356502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356502#issuecomment-2480629450
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is clearly an improvement, and would be nice for nix-darwin. However I’m a bit worried about the Hyrum’s law implications here, since it is likely that people are already doing manual escaping to work around this in the wild. It may have to be an option, or else perhaps renaming the function and gradually deprecating the old one.
