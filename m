From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/services/deskflow
Date: Thu, 26 Feb 2026 19:49:45 +0000
Message-ID: <413345.c3968845345@nixpkgs.nixlore.dev>
In-Reply-To: <413345@nixpkgs.nixlore.dev>
References: <413345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413345#issuecomment-3968845345
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve The reason for it to belong in `home-manager` is because Input Leap and Deskflow both rely on XDG Portals for screen-sharing, and whilst I know Input Leap doesn't support running at boot at least (@sithlord48 please correct me for Deskflow), and Deskflow might not either, it _doesn't_ make sense for the service to run as a system service.

As a user service, yes. But not pre-login.

That's why i feel its better off belonging in `home-manager`, than in Nixpkgs.

If you have any suggestions or could correct me on the subject of these services running as a user service, please do share! I'd be interested to know.
