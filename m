From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: update license
Date: Sat, 31 May 2025 16:33:12 +0000
Message-ID: <385857.c2925414244@nixpkgs.nixlore.dev>
In-Reply-To: <385857@nixpkgs.nixlore.dev>
References: <385857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385857#issuecomment-2925414244
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the combination of:

> These Terms only apply to the Executable Code version of Firefox, not the Firefox source code.

and:

> the “Executable Code" version of the Firefox web browser, which is the ready-to-run version of Firefox from an authorized source that you can open and use right away.

suggests to me that this is limited to the official Firefox binaries from mozilla.org. (I dislike the lack of information about what an "authorized source" is – again, these terms seem poorly-drafted beyond belief – but I presume someone would have pointed it out if nixpkgs/hydra/"we" had been declared to be one.)
