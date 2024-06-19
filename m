From: "reinux" <reinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy: pipewire connection fails
Date: Wed, 19 Jun 2024 02:49:50 +0000
Message-ID: <307061.c2177444076@nixpkgs.nixlore.dev>
In-Reply-To: <307061@nixpkgs.nixlore.dev>
References: <307061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307061#issuecomment-2177444076
X-GitHub-Login: reinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thought it was just me. Have you been able to run it in HM? I thought it might be because of user permissions, though I added `mopidy` to `audio` and that didn't seem to do it.
The service doesn't even seem to start when running in HM, but I do get the same GStreamer error running it as a nix service.
