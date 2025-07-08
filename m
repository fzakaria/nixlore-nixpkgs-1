From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmpfiles.d permissions not applied on activation
Date: Tue, 08 Jul 2025 20:47:03 +0000
Message-ID: <365584.c3050258566@nixpkgs.nixlore.dev>
In-Reply-To: <365584@nixpkgs.nixlore.dev>
References: <365584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365584#issuecomment-3050258566
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah - actually, rebooting the system causes the permissions to be correct, and then even just `sudo /run/current-system/activate` breaks the permissions.
