From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filezilla: 3.66.4 -> 3.66.5
Date: Tue, 19 Mar 2024 13:15:14 +0000
Message-ID: <294481.c2007149040@nixpkgs.nixlore.dev>
In-Reply-To: <294481@nixpkgs.nixlore.dev>
References: <294481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294481#issuecomment-2007149040
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still getting this error. I can do a temporary install, but not rebuild.

Are you upgrading the channel in the same way as you upgraded when it started failing? Because the channel has updated and it contains the fix, so I guess you're not running from the latest nixos 23.11 channel like you think?
