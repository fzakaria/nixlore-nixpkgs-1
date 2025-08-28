From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: missing systemd-sysupdated service
Date: Thu, 28 Aug 2025 10:47:09 +0000
Message-ID: <420485.c3232979078@nixpkgs.nixlore.dev>
In-Reply-To: <420485@nixpkgs.nixlore.dev>
References: <420485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420485#issuecomment-3232979078
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@simaotwx, before i have seen @jmbaur's changes, i used your suggestions 1:1 in my code to use `updatectl <list/check/update>` and it worked as expected.
With @jmbaur's changes, the same workflow works out of the box, which makes it seem to work exactly like that without anything else that's left missing.
