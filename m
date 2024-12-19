From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: 2024-09 -> 2024-12
Date: Thu, 19 Dec 2024 22:52:38 +0000
Message-ID: <366594.c2555911386@nixpkgs.nixlore.dev>
In-Reply-To: <366594@nixpkgs.nixlore.dev>
References: <366594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366594#issuecomment-2555911386
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gack, I had to rebase past 4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc before opening the PR (but after testing locally).  And it looks like I somehow typo'd the value of `timestamp` so that it ended with `021800` when it should've been `201800`!  Should be fixed now, sorry!
