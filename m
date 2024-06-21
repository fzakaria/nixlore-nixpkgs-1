From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny: 3.1.0 -> 3.2.0
Date: Fri, 21 Jun 2024 14:23:45 +0000
Message-ID: <267754.c2182855583@nixpkgs.nixlore.dev>
In-Reply-To: <267754@nixpkgs.nixlore.dev>
References: <267754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267754#issuecomment-2182855583
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor we can't, as the `cinny` and `cinny-desktop` versions have to match. Best I can do is downgrade the Cargo.lock file. I'm running out of memory so I can't build it, maybe ofborg can.
