From: "SrEstegosaurio" <SrEstegosaurio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications (gnome related possibly) don't work after update
Date: Thu, 07 Nov 2024 15:39:52 +0000
Message-ID: <353990.c2462557200@nixpkgs.nixlore.dev>
In-Reply-To: <353990@nixpkgs.nixlore.dev>
References: <353990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353990#issuecomment-2462557200
X-GitHub-Login: SrEstegosaurio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm encountering the same issue with both `easyeffects` and `pavucontrol`. Adding `GSK_RENDERER=gl` does solve the issue.

Maybe related: https://discussion.fedoraproject.org/t/gdk-message-error-71-protocol-error-dispatching-to-wayland-display/127927/1
