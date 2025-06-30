From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: refresh package
Date: Mon, 30 Jun 2025 09:14:19 +0000
Message-ID: <421185.c3018399502@nixpkgs.nixlore.dev>
In-Reply-To: <421185@nixpkgs.nixlore.dev>
References: <421185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421185#issuecomment-3018399502
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will go back to work... my phone started blowing up, @Soveu if you want to, you could open an Issue, then we can discuss potential refactor steps there

Sure, no pressure :wink: 

> On my side, I'm not sure about this refactor. A lot of dependencies seems to be removed (like all the qt plugins or all the wayland/ozone packages) without really knowing the consequences afterward. (Please explain me if I missed something)

It was not needed to make it work and as far as I know, wayland/ozone is only necessary for nvidia users? And even then I'm not sure if they really need it on newer GPU drivers.
