From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Arcan updates
Date: Wed, 06 Dec 2023 01:23:57 +0000
Message-ID: <270301.c1841924074@nixpkgs.nixlore.dev>
In-Reply-To: <270301@nixpkgs.nixlore.dev>
References: <270301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270301#issuecomment-1841924074
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The move to top-level changes the espeak, ffmpeg and harfbuzz inputs. This seems to have been the intention for ffmpeg, but there is no indication of this being the case in the commit history.

Originally I used the `-full` variants to ensure nothing was missed. However they work fine with the default ones.


P.S.: I kept espeak-ng now.
