From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] buildFHSEnv: disable security features by default
Date: Sat, 04 Nov 2023 13:19:19 +0000
Message-ID: <262726.c1793441629@nixpkgs.nixlore.dev>
In-Reply-To: <262726@nixpkgs.nixlore.dev>
References: <262726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262726#issuecomment-1793441629
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that 23.11 is on the doorstep, I don't think we should backport this. If individual packages need it for bug fixes, set the flags in those packages.
