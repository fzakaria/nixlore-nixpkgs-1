From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack: Could not initialize GLFW
Date: Tue, 11 Jun 2024 20:02:23 +0000
Message-ID: <318205.c2161515270@nixpkgs.nixlore.dev>
In-Reply-To: <318205@nixpkgs.nixlore.dev>
References: <318205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318205#issuecomment-2161515270
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just discovered that this only happens on Wayland. 
X11 has no issues launching the app.

Not sure if this is connected, but I also have issue with `gwe` on Wayland:
https://github.com/NixOS/nixpkgs/issues/319117
