From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.campeek: Doesn't work due to the extension uses /bin/bash
Date: Mon, 02 Jun 2025 05:02:55 +0000
Message-ID: <412973.c2928764412@nixpkgs.nixlore.dev>
In-Reply-To: <412973@nixpkgs.nixlore.dev>
References: <412973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412973#issuecomment-2928764412
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a pull request on upstream. But it seems that more patches are needed as the extension requires `gst-launch-1.0` and `v4l2-ctl`
