From: "jottr" <jottr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patch code-cursor to remove double window header
Date: Sun, 05 Jan 2025 15:44:18 +0000
Message-ID: <348282.c2571667677@nixpkgs.nixlore.dev>
In-Reply-To: <348282@nixpkgs.nixlore.dev>
References: <348282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348282#issuecomment-2571667677
X-GitHub-Login: jottr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> A safer alternative would be to add an option to use the native titlebar -- see https://forum.cursor.com/t/double-title-bars-on-ubuntu-appimage/1316/3

That's the first thing I tested. Sadly, this still results in significant loss of screen real estate, which becomes an issue on smaller screens.  
Maybe one could simply add an option to the module that allows the users to enable the patch if desired.
