From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubelet: unable to initialize unpacker: no unpack platforms defined: invalid argument
Date: Sat, 28 Jun 2025 13:45:47 +0000
Message-ID: <414683.c3015281372@nixpkgs.nixlore.dev>
In-Reply-To: <414683@nixpkgs.nixlore.dev>
References: <414683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414683#issuecomment-3015281372
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Containerd 2.1.3 has now reached 25.05.

@EmilCh You might want to check if updating and using the extra `unpack_config` snippet from above solves your problem.

I'm going to stop looking at this issue since it's fixed for me.
