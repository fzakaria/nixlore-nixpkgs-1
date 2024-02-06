From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: default to lets encrypt production URL instead of null, mention lets encrypt staging URI
Date: Tue, 06 Feb 2024 18:52:52 +0000
Message-ID: <270221.c1930561704@nixpkgs.nixlore.dev>
In-Reply-To: <270221@nixpkgs.nixlore.dev>
References: <270221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270221#issuecomment-1930561704
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR changes `accountHash`?
If yes, then it may mess up certificate renewals if CAA records in DNS are used.
