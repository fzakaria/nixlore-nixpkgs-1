From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Mon, 18 Mar 2024 10:43:14 +0000
Message-ID: <296867.c2003561159@nixpkgs.nixlore.dev>
In-Reply-To: <296867@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#issuecomment-2003561159
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about `SATA_MOBILE_LPM_POLICY=3`? Both the distributions you mentioned have it and it should be a significant power saving.
