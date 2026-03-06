From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deprecate pkgs.light?
Date: Fri, 06 Mar 2026 07:23:58 +0000
Message-ID: <354405.c4010054381@nixpkgs.nixlore.dev>
In-Reply-To: <354405@nixpkgs.nixlore.dev>
References: <354405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354405#issuecomment-4010054381
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we somehow add a hint either to that deprecation message or better to the description of `hardware.acpilight.enable`, that it has nothing to do with X?

``
Enable acpilight. This will allow brightness control via
xbacklight from users in the video group
``

reads like it requires X to work due to the `xbacklight` name.
I tripped over this and wasted time trying to compute percentages from parsing the output of `brightnessctl g`, even though `acpilight` can just do that (and is in far better shape in general).
