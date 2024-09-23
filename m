From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Mon, 23 Sep 2024 20:07:45 +0000
Message-ID: <336988.c2369269942@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2369269942
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> awesome change, thanks for the work

Thank you!

> is it a problem if we keep the enablePrivSep 

No, of course not: I can make another PR to bring back the option. I'm just not sure whether to wait for the changes to reach master, or do another one targeting staging.
