From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envfs: 1.0.3 -> 1.0.6
Date: Thu, 21 Mar 2024 17:20:06 +0000
Message-ID: <297142.c2013108165@nixpkgs.nixlore.dev>
In-Reply-To: <297142@nixpkgs.nixlore.dev>
References: <297142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297142#issuecomment-2013108165
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that upgrading to envfs without reboot will unmount /bin...
Looking for a better way to ensure /bin
