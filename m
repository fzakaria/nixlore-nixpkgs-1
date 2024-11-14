From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ventoy missing code to enable GUI
Date: Thu, 14 Nov 2024 01:44:53 +0000
Message-ID: <355407.c2475182400@nixpkgs.nixlore.dev>
In-Reply-To: <355407@nixpkgs.nixlore.dev>
References: <355407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355407#issuecomment-2475182400
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GUI was removed by default in #141616 for the reason that it was unable to auto-detect the correct GUI type in all situations.

Also, the two overrides should be consolidated to just one override in #355196.
