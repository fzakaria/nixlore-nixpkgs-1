From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 13 Nov 2023 03:21:45 +0000
Message-ID: <265783.c1807417869@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#issuecomment-1807417869
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering ``/proc/PID/environ`` is permission limited, only being read by the owner of the process (and root).  
This makes it actually more secure than the ``data.json``, or am I missing something completely?

Considering each will last for 30s is that realy somethign to go after?  
Especially since on a non nixos system they may persist for far longer?
