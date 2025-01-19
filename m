From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitorcontrol: 4.2.0 -> 4.3.3
Date: Sun, 19 Jan 2025 14:01:54 +0000
Message-ID: <373444.c2600874532@nixpkgs.nixlore.dev>
In-Reply-To: <373444@nixpkgs.nixlore.dev>
References: <373444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373444#issuecomment-2600874532
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built it using the community builder without any issues during compilation. Although it fails now. My guess is that it would have failed but I was running the same commands on the community builder as I would my regular machine but since it doesn't have the same command aliases as my regular machine and doesn't append the --rebuild and --refresh flags which I would usually have, it never failed when undergoing initial build checks. Would have to investigate more when I'm free next.
