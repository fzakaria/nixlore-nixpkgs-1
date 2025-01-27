From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Mon, 27 Jan 2025 15:36:24 +0000
Message-ID: <368739.c2616091606@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2616091606
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! 👋
No issues here,
Just came to ask,
DId they fix something up? or maybe change something?
I faced the same issue again in between (which i just again did `extend-balance-reduce`) but today however
before doing the `extend-balance-reduce` i again did `sudo nix-collect-garbage -d` and to my surprise for a split second it showed the same error as before with no space left for 3 times repeating and ignored it somehow and ran the command regardless and it cleared my storage!
Did something change?
If i remember correctly, i only added 2 Gb a while back since i was building a nix package but it became full as well later on.
