From: "K4R7IK" <K4R7IK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-desktop/kwin: kwin crashing on login
Date: Thu, 26 Jun 2025 13:45:37 +0000
Message-ID: <420137.c3008559624@nixpkgs.nixlore.dev>
In-Reply-To: <420137@nixpkgs.nixlore.dev>
References: <420137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420137#issuecomment-3008559624
X-GitHub-Login: K4R7IK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Svenum I was looking at the bug thread which @K900 shared. Some guy said the issue fixed by removing `~/.config/ksmserverrc`

I did the same and can't see any crashes for now.
