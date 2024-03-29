From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Fri, 29 Mar 2024 19:20:53 +0000
Message-ID: <300055.c2027649865@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2027649865
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaen Likely we could be impacted still, I thought they tested on Debian which obviously uses the standard FHS and not the Nix one. I don't think what the argv0 dirname part of the path is matters exactly, as long as it is sshd.
