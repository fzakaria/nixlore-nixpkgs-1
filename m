From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Private Internet Access VPN
Date: Sat, 29 Mar 2025 07:34:55 +0000
Message-ID: <347539.c2763212524@nixpkgs.nixlore.dev>
In-Reply-To: <347539@nixpkgs.nixlore.dev>
References: <347539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347539#issuecomment-2763212524
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i haven't read your code yet but doesn't this put the username and password in the nix store?

No, that info has to be passed in `usernameFile` and `passwordFile`, exactly to avoid that.
