From: "LennysLounge" <LennysLounge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Desktop: Display bounds broken & mouse-click completely unusable, userland entirely broken on 23.11
Date: Mon, 04 Mar 2024 13:52:56 +0000
Message-ID: <273549.c1976629967@nixpkgs.nixlore.dev>
In-Reply-To: <273549@nixpkgs.nixlore.dev>
References: <273549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273549#issuecomment-1976629967
X-GitHub-Login: LennysLounge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay i think i found the solution to my problem. 
I have two monitors and whenever i logged in i noticed that the ui was displayed one monitor but the mouse input came from the other. This made it seam like nothing was working.

What fixed it was enabling the nvidia drivers. Yeah i know, maybe that should have been obvious but hey i didnt know that would be a driver problem.

Since OP seams to use wayland im gonna guess that the nvidia drivers are not going to fix ops problem.
