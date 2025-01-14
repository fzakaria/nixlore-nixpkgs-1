From: "imvaskel" <imvaskel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Soteria systemd service does not start
Date: Tue, 14 Jan 2025 19:31:01 +0000
Message-ID: <373290.c2590942512@nixpkgs.nixlore.dev>
In-Reply-To: <373290@nixpkgs.nixlore.dev>
References: <373290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373290#issuecomment-2590942512
X-GitHub-Login: imvaskel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintainer here - I have just pushed a change that should hopefully fix this and instead use the process id subject. However, I am unable to test it myself due to not having a Linux environment available. It's built via CI to [garnix](https://garnix.io/commit/2b07fd4a4e69d822e2235b91eda6fd97c4c0f7b8) if you would like to try it out and report back.
