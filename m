From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Soteria systemd service does not start
Date: Mon, 13 Jan 2025 01:25:56 +0000
Message-ID: <373290.c2586023201@nixpkgs.nixlore.dev>
In-Reply-To: <373290@nixpkgs.nixlore.dev>
References: <373290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373290#issuecomment-2586023201
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Value::new(std::env::var("XDG_SESSION_ID")?)

Perhaps we can get upstream to lax this requirement?

I'll investigate this later. A quick fix would be I think to configure UWSM to launch Sway. It automatically sets and manages systemd and xdg deps (including env vars).

CC @NotAShelf soteria maintainer
