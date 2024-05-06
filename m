From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: include `pulseaudio` in fhs
Date: Mon, 06 May 2024 08:51:28 +0000
Message-ID: <309485.c2095486149@nixpkgs.nixlore.dev>
In-Reply-To: <309485@nixpkgs.nixlore.dev>
References: <309485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309485#issuecomment-2095486149
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, turns out `~/.config/pipewire` was messing with it. Deleting that (having it use the default config) solves latency both with and without pulseaudio lib in the FHS actually. Probably not a bad idea to have it in the FHS still though, due to the past history with it.
