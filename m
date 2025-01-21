From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binaries built from nixpkgs can't access local network outside of GUI or SSH sessions on macOS 15
Date: Tue, 21 Jan 2025 01:31:54 +0000
Message-ID: <375072.c2603450454@nixpkgs.nixlore.dev>
In-Reply-To: <375072@nixpkgs.nixlore.dev>
References: <375072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375072#issuecomment-2603450454
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't replicate any difference between using nixpkgs SSH and `/usr/bin/ssh`. I've been testing with `/sbin/ping` and nixpkgs `ping` from `inetutils`, and I do see the rest of what you're describing, though
