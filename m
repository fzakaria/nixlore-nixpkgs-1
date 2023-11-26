From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch
Date: Sun, 26 Nov 2023 10:56:40 +0000
Message-ID: <266260.c1826751297@nixpkgs.nixlore.dev>
In-Reply-To: <266260@nixpkgs.nixlore.dev>
References: <266260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266260#issuecomment-1826751297
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the steam from that PR and it did resolve the console warnings. However, I'm still seeing it stall on "downloading user data." By messing about with `-vgui` and `--reset` I can get it to eventually open (maybe 10% of the time) - but the main window is blank (friends is visible and works - go figure).

I'm on Sway.
