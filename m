From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: Random crashes since upgrading to 23.11
Date: Fri, 05 Jan 2024 22:39:11 +0000
Message-ID: <274999.c1879342722@nixpkgs.nixlore.dev>
In-Reply-To: <274999@nixpkgs.nixlore.dev>
References: <274999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274999#issuecomment-1879342722
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some situations I have now spotted, after further use. I'm not sure if they're actually *new* issues caused by the bump, or really 23.05 issues re-spotted after messing with my settings / trying out other packages again.

- All variants of `eclipses.*` crash the compositor 100% of the time when launched
- Notification pop-ups have the possibility of crashing the compositor, but this doesn't always happen. I've seen this happen in the following situations:
  - while watching a YouTube video in fullscreen / in the process of toggling fullscreen mode
  - while playing a game in fullscreen
  - switching workspaces
