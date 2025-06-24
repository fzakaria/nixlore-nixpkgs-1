From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Tue, 24 Jun 2025 12:11:13 +0000
Message-ID: <419493.c3000097696@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3000097696
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I forgot that systemd is basically a hard requirement for `nix` (at least in a practical purpose and we--the COSMIC team--don't support darwin, I hope).
> 
> Not really. Nix should work fine on Linux systems without systemd, and many Wayland compositors support FreeBSD. (I don't know about COSMIC.) Given my understanding of how systemd and D-Bus interact, it seems to me the right thing to do would be to first try systemd, then fall back to D-Bus, rather than the other way around like this PR currently does.

Sorry, I should've mentioned this earlier but `dbus-update-activation-environment` does exactly what you said the right thing to do is.
