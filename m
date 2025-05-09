From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: move General.UseDefaultInterface to DriverQuirks.DefaultInterface
Date: Fri, 09 May 2025 04:13:39 +0000
Message-ID: <397001.c2865046431@nixpkgs.nixlore.dev>
In-Reply-To: <397001@nixpkgs.nixlore.dev>
References: <397001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397001#issuecomment-2865046431
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My only concern: is it worth informing users who manually touch this option in settings, to migrate?

iwd prints out a message that users can see in the journal, so i didn't bother adding this initially. i'm not sure of the removal schedule for it from upstream, but yeah, it probably wouldn't hurt to catch it here and inform users during the build.

given the potential for an issue if both options are set (this is untested, but you do bring up a good point), do you think a warning is enough -- or should we throw an error?
