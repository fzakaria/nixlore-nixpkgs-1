From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libadwaita-without-adwaita
Date: Thu, 01 Jan 2026 20:14:02 +0000
Message-ID: <270458.c3704068567@nixpkgs.nixlore.dev>
In-Reply-To: <270458@nixpkgs.nixlore.dev>
References: <270458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270458#issuecomment-3704068567
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with having this as “personal config” is that it requires a code change to libadwaita and thus a mass-rebuild or resorting to `replaceDependencies`. The patch could be adopted to make it opt-in at runtime, but IMO it would be a benefit to customizability (without mass rebuild) to have this as part of libadwaita. I’m willing to do the work, but I’m not sure if it would be accepted.

libadapta is likely not viable (at least as a default) since it is a fork that is now far behind.
