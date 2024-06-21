From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: WINEPREFIX doesn't auto upgrade due to failing timestamp check
Date: Fri, 21 Jun 2024 00:49:21 +0000
Message-ID: <321334.c2181790184@nixpkgs.nixlore.dev>
In-Reply-To: <321334@nixpkgs.nixlore.dev>
References: <321334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321334#issuecomment-2181790184
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also wouldn't a time in the past lead to always upgrading?

The time never changes, so it won’t ever upgrade automatically.
