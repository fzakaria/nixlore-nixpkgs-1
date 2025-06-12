From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: path-of-building: does not render on Wayland
Date: Thu, 12 Jun 2025 23:09:17 +0000
Message-ID: <416014.c2968400971@nixpkgs.nixlore.dev>
In-Reply-To: <416014@nixpkgs.nixlore.dev>
References: <416014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416014#issuecomment-2968400971
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVidia drivers. Looks like my flake's a bit out of date so it's 570.153.02, not the 575 that's in unstable today. unstable won't build for me at the moment (some sort of docs building issue, I didn't investigate much), so I have now switched this system to release-25.05 which has the same version, nvidia-open 6.13.12-570.153.02.

Running the Flatpak, I have the same issue, so this is certainly an upstream issue or an issue with the NVidia drivers. Here is the upstream bug, reported by someone else a few days ago. https://github.com/flathub/community.pathofbuilding.PathOfBuilding/issues/140

So it seems likely this is not NixOS-specific as it looks like the person who posted that bug is running Fedora.

Here's some Qt debug logs from running pobfrontend in case they're interesting. https://gist.github.com/dyfrgi/3fa1792d9589e7f21c474ed4aa7e20b2
