From: "Lymia" <Lymia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Fri, 29 Mar 2024 19:55:10 +0000
Message-ID: <300055.c2027678267@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2027678267
X-GitHub-Login: Lymia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what's been posted online, it sounds like this particular backdoor seems to only try to inject stuff into .rpm and .deb builds of XZ. Biggest worry for nixos is whether previous versions had other backdoors too.
