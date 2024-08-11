From: "Reikimann" <Reikimann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: Added option to disable the Wayland wrapper
Date: Sun, 11 Aug 2024 15:50:29 +0000
Message-ID: <333906.c2282802739@nixpkgs.nixlore.dev>
In-Reply-To: <333906@nixpkgs.nixlore.dev>
References: <333906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333906#issuecomment-2282802739
X-GitHub-Login: Reikimann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey :)
The reason I added the option is because I get the following error when running the program:
`libEGL warning: egl: failed to create dri2 screen`. I get only a window border with my wallpaper visible in the window.
I run the Nvidia Pascal 1080 card on wayland and after some research it seemed to be a videodriver issue on old Nvida cards. Disabling the Wayland wrapper seemed to be the way to go; running in xwayland fixed my issue.

> (Also for future reference, we don't use "conventional commits", please refer to our contributing guide or previous PRs for the format.)

I read the Contributing.md guide, could you please expand on what you mean my "conventional commits"? (This is my first PR related to the NixOS project) 😄
