From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Flutter's reference to the `arch` binary on macOS
Date: Fri, 15 Mar 2024 13:34:10 +0000
Message-ID: <295650.c1999677102@nixpkgs.nixlore.dev>
In-Reply-To: <295650@nixpkgs.nixlore.dev>
References: <295650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295650#issuecomment-1999677102
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of packaging a separate one, can we fix the system_cmds derivation to provide the missing command? At worst, it ignores the Xcode project and builds the command directly.

I plan to update the _cmds derivations eventually (once I can recover my Meson build files but also after the SDK and other stuff I need to do), but that should be an easy fix.
