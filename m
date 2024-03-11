From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `virt-manager` cannot save preference since nixpkgs-23.11-darwin on macOS
Date: Mon, 11 Mar 2024 05:19:19 +0000
Message-ID: <294640.c1987652076@nixpkgs.nixlore.dev>
In-Reply-To: <294640@nixpkgs.nixlore.dev>
References: <294640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294640#issuecomment-1987652076
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No my fault! I should have paid closer attention to the description.

similar issue from searching:

- https://unix.stackexchange.com/questions/382300/ssconvert-2156-dconf-warning-failed-to-commit-changes-to-dconf-cannot-sp
- https://vermaden.wordpress.com/2023/08/19/quick-dbus-fix/

I'm guessing macos doesn't use dbus?

Do you have `cat /var/lib/dbus/machine-id`?

Sorry I'm not super experinced! Just randomly thought I'd try to help.

edit:

another random thought:

what happens if you try to launch `GSETTINGS_BACKEND=keyfile virt-manager` virt-manager without it using dconf?
