From: "tiecia" <tiecia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify doesn't open after upgrade
Date: Sat, 23 Mar 2024 21:39:52 +0000
Message-ID: <295670.c2016609894@nixpkgs.nixlore.dev>
In-Reply-To: <295670@nixpkgs.nixlore.dev>
References: <295670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295670#issuecomment-2016609894
X-GitHub-Login: tiecia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this same issue after a `nxpkgs` update today on unstable. Removing `~/.cache/spotify` and rebooting fixed it for me.
