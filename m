From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/startx: remove graphical-session assertions
Date: Mon, 31 Mar 2025 10:57:02 +0000
Message-ID: <394118.c2765873648@nixpkgs.nixlore.dev>
In-Reply-To: <394118@nixpkgs.nixlore.dev>
References: <394118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394118#issuecomment-2765873648
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be merged as is, the assertions are not essential. I'll try to figure out an alternative to raise an error in case the variables are missing, but this was really the only way I could think of.
