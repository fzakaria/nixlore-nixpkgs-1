From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing Tray: fails to open web ui in new tab or embedded into the app
Date: Thu, 23 May 2024 06:38:04 +0000
Message-ID: <313566.c2126342035@nixpkgs.nixlore.dev>
In-Reply-To: <313566@nixpkgs.nixlore.dev>
References: <313566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313566#issuecomment-2126342035
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Sounds like a personal, specific user error. Are you using the syncthing NixOS module? Because it is not trivial to make syncthingtray get access to the API of it, if it is running under a dedicated `syncthing` user.
> 
> Just checked and its running under me.

It is no surprise that `syncthingtray` runs as your user. I was talking about the `syncthing` daemon - does it run under your user?
