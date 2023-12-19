From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Tue, 19 Dec 2023 22:24:54 +0000
Message-ID: <275384.c1863556643@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1863556643
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you using a Wayland-based desktop environmnent such as GNOME? Maybe Xwayland is missing in your setup.

I am using KDE / Xorg. 
I did try KDE / Wayland today, but Steam itself was flickering so wildly it was plausibly seizure-inducing.
That's something I've never seen before on Xorg, so I went back to my regular KDE / Xorg session.

**EDIT:** 
I just installed XWayland and tried KDE / Wayland again. 
That works, so that just became the path of least resistance (sort of, the Steam flickering issue remains).

That said, if anything else is needed from me, please let me know. 
I'd still like this issue resolved.
