From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix minor issue in actual service
Date: Sun, 15 Jun 2025 10:54:50 +0000
Message-ID: <415852.c2973654852@nixpkgs.nixlore.dev>
In-Reply-To: <415852@nixpkgs.nixlore.dev>
References: <415852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415852#issuecomment-2973654852
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because systemd `StateDirectory` is in `/var/lib`. You can't just change this to anything else.
