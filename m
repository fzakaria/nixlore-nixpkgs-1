From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: do not force wayland platform in gappsWrapperArgs
Date: Tue, 08 Oct 2024 21:53:17 +0000
Message-ID: <346189.c2400887507@nixpkgs.nixlore.dev>
In-Reply-To: <346189@nixpkgs.nixlore.dev>
References: <346189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346189#issuecomment-2400887507
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs-review and ofBorg seem to agree that these changes don't cause a rebuild, not sure what that's about.

I checked out the PR branch, merged master into it manually and built wire-desktop and now the program opens to the login prompt so the fix seems to be working :+1:
