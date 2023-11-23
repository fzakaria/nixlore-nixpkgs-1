From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: add openssl dependency
Date: Thu, 23 Nov 2023 00:14:34 +0000
Message-ID: <267733.c1823683421@nixpkgs.nixlore.dev>
In-Reply-To: <267733@nixpkgs.nixlore.dev>
References: <267733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267733#issuecomment-1823683421
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...of course that works. WHY IS THERE A CACHE FOR THIS??? Thanks for pointing it out. I'll change the PR description. Maybe some other application can benefit from having https support in the regular gstreamer plugins?

Well I could remove libsoup as a dep which would he nice.
