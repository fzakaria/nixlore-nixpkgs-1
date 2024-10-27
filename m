From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: services.frigate
Date: Sun, 27 Oct 2024 23:24:56 +0000
Message-ID: <351760.c2440216494@nixpkgs.nixlore.dev>
In-Reply-To: <351760@nixpkgs.nixlore.dev>
References: <351760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351760#issuecomment-2440216494
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning it back to ffmpeg 6 makes it work, as you might have found out yourself in the upstream issue.
