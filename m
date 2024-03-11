From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: move out of x11
Date: Mon, 11 Mar 2024 23:01:28 +0000
Message-ID: <292141.r1929729175@nixpkgs.nixlore.dev>
In-Reply-To: <292141@nixpkgs.nixlore.dev>
References: <292141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292141#pullrequestreview-1929729175
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

i use that pr since some days on my fork, i like the idea of moving the desktop managers out of the xserver config namespace, as the major ones are pushing to wayland (only) sessions, so it might be a good idea to unrelate it in our config as well

Reviewed-by: Shawn8901 <Shawn8901@users.noreply.github.com>
