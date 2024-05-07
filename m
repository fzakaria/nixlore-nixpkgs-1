From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox not respond any mouse clik on entire menu & it window
Date: Tue, 07 May 2024 11:09:23 +0000
Message-ID: <309699.c2098151801@nixpkgs.nixlore.dev>
In-Reply-To: <309699@nixpkgs.nixlore.dev>
References: <309699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309699#issuecomment-2098151801
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using GNOME on Wayland by any chance? I have had the same issue on a few Wayland compositors, and using Virtualbox in an X11 session or rootful Xwayland window partially solved the issue for me, as Virtualbox and Wayland do not always play nice together. Though, your issue could very well have a different source.
