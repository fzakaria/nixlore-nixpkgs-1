From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpclient refers to /usr/bin/gpservice
Date: Fri, 19 Dec 2025 22:08:30 +0000
Message-ID: <350111.c3676814089@nixpkgs.nixlore.dev>
In-Reply-To: <350111@nixpkgs.nixlore.dev>
References: <350111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350111#issuecomment-3676814089
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the paywall is interesting and probably reduces the number of users that want to use the GUI, that was not really my main reason for avoiding packaging the GUI for v2. The author of the project has the right to take it in the direction he envisions. It's his project and it is hard to work on a project like that without any funding. VPN software at the end of the day has major security responsibilities. Since this software is not coming from a corporation or entity that can be trivially held accountable, the risk of a keylogger or other type of malicious middleware for breaching the private intranet could be packaged into the closed source binary blob without trivial visibility.
