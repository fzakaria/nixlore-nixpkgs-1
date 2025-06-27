From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.x: Hardware Acceleration fails on Wayland on Electron apps and Chromium browsers
Date: Fri, 27 Jun 2025 12:30:26 +0000
Message-ID: <382612.c3012896733@nixpkgs.nixlore.dev>
In-Reply-To: <382612@nixpkgs.nixlore.dev>
References: <382612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382612#issuecomment-3012896733
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron is a big thing for this issue honestly. And thats not fixed as far as i understand.

No working hardware acceleration in Electron Apps means there is no HA in Discord for example as well. 

Just because Chromium fixed it upstream doesnt mean than Electron did and also not that those fixes arrived in nixpkgs.

I also think this issue is not ready to be closed. Its at most half fixed and only in upstream, im not sure what the policy is or if one exists, but i think its not sensible to have upstream only half fixed be the cause to close an issue.
