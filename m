From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: Can't find any call audio devices (Regression!)
Date: Sat, 17 May 2025 14:12:10 +0000
Message-ID: <407967.c2888419280@nixpkgs.nixlore.dev>
In-Reply-To: <407967@nixpkgs.nixlore.dev>
References: <407967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407967#issuecomment-2888419280
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't happen with prebuilt ringrtc so the problem is probably with `webrtc` or `ringrtc` derivation. I'll look into it more later and try to figure out how to fix that. We can also revert #397112 as a workaround.
