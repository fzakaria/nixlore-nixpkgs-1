From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.gnome.gnome-settings-daemon: allow disabling of arbitrary plugins
Date: Sat, 27 Jan 2024 16:34:53 +0000
Message-ID: <284118.r1847126358@nixpkgs.nixlore.dev>
In-Reply-To: <284118@nixpkgs.nixlore.dev>
References: <284118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284118#pullrequestreview-1847126358
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the pull request. Unfortunately, I do not think this is something we want to support:

- the feature will be only useful for a tiny minority of users
- it makes it too easy to shoot oneself into one’s foot
  - get a broken system
  - change options that trigger larger packager rebuilds can be confusing
- it can be relatively easily achieved by an overlay 
- the option description adds non-negligible maintenance cost for updates
