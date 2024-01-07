From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: bind dbus session bus into place when privateTmp enabled
Date: Sun, 07 Jan 2024 22:17:41 +0000
Message-ID: <278917.c1880194530@nixpkgs.nixlore.dev>
In-Reply-To: <278917@nixpkgs.nixlore.dev>
References: <278917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278917#issuecomment-1880194530
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made something very similar to this, before I saw that you already had this up, @tejing1

I still made my PR https://github.com/NixOS/nixpkgs/pull/279464, because I think my variant for parsing is a lot simpler, if using a bash-specific regex parsing ...
