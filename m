From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsm: prefer user env binaries at runtime
Date: Tue, 26 Nov 2024 08:50:46 +0000
Message-ID: <358883.c2500022560@nixpkgs.nixlore.dev>
In-Reply-To: <358883@nixpkgs.nixlore.dev>
References: <358883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358883#issuecomment-2500022560
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the PATH for systemd services has nothing to do with what the PATH for the user session.

Isn't that one of the major use cases of UWSM? I mainly rely on UWSM to keep my systemd environment in sync with my user environment, as I start many auxiliary desktop services through systemd
