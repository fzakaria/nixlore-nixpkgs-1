From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Arcan updates
Date: Wed, 06 Dec 2023 01:16:49 +0000
Message-ID: <270301.r1766403364@nixpkgs.nixlore.dev>
In-Reply-To: <270301@nixpkgs.nixlore.dev>
References: <270301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270301#pullrequestreview-1766403364
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The move to top-level changes the espeak, ffmpeg and harfbuzz inputs. This seems to have been the intention for ffmpeg, but there is no indication of this being the case in the commit history.

Looks mostly good to me, except
