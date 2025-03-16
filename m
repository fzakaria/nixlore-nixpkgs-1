From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sun, 16 Mar 2025 17:38:59 +0000
Message-ID: <287923.c2727558469@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2727558469
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the only issue left is that there is no type description for the `gendeepINI` function. It's not really clear if it's necessary for a nixOS module function to have a type description. If you have any experience with this you could share your thoughts on this.

From my limited experience I have not yet encountered a type description in a service module. So I believe it's not necessary. But correct me if I'm wrong.

Fwif, this is the type that chatGPT returns:
`gendeepINI :: { mkKeyValue: (String -> String -> String) } -> String -> Any -> String`
