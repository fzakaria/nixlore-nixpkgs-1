From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Remove all uses of `lib.mdDoc`
Date: Mon, 15 Apr 2024 20:29:27 +0000
Message-ID: <300735.c2057749194@nixpkgs.nixlore.dev>
In-Reply-To: <300735@nixpkgs.nixlore.dev>
References: <300735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300735#issuecomment-2057749194
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah sorry for the breakage everyone — I added that warning assuming it would be fine, but missed that `mdDoc` was only exposed via an `inherit` into `lib.mdDoc` (which of course got automatically removed along with all the other inherits).
