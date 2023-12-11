From: "WinterMute" <WinterMute@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devkitPPC: init at r44.2
Date: Mon, 11 Dec 2023 16:27:02 +0000
Message-ID: <273547.c1850425391@nixpkgs.nixlore.dev>
In-Reply-To: <273547@nixpkgs.nixlore.dev>
References: <273547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273547#issuecomment-1850425391
X-GitHub-Login: WinterMute
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw: devkitPro do not want their tools repackaged and paths changed. The entire point of what we do is standardisation of the tools and the supplied libraries. We recommend using pacman to obtain the tools and libraries for that reason and everything is self contained within /opt/devkitpro. Having packages maintained by others risks having out of date and/or incompatible packages which ultimately provide poor service to our users.

Thanks for your understanding and apologies for any drama. It's certainly not our intention to cause problems for anyone.
