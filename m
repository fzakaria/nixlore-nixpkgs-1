From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Mon, 11 Nov 2024 07:05:01 +0000
Message-ID: <347651.c2467387924@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2467387924
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Desktop Entry ID is the .desktop file itself. uwsm will search through all the sessions to find the one provided. A full path can also be passed.

This is also the case for `uwsm app`, which I've adapted an [anyrun plugin](https://github.com/fufexan/anyrun/commit/3bc08db41dec30cd4278597c1c4bd7cf66b15fe0) for.
