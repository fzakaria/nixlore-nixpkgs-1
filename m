From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL errors on xorg/swrast with mesa 24.2.1
Date: Thu, 05 Sep 2024 08:07:14 +0000
Message-ID: <339703.c2330878015@nixpkgs.nixlore.dev>
In-Reply-To: <339703@nixpkgs.nixlore.dev>
References: <339703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339703#issuecomment-2330878015
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is specifically on setups that would normally need to fall back to software rendering, right?

Yes, seems like it.
Sorry, I tested on my machine by switching to xorg/intel, but probably did something wrong before (due to it being on laptop with nvidia).
At least `kitty`, `wayst`, `darktile` seem to open properly.
