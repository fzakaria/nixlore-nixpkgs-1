From: "Ithvr" <Ithvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: labwc-tweaks Error opening file: No such file or directory
Date: Mon, 08 Jan 2024 20:40:29 +0000
Message-ID: <279659.c1881787547@nixpkgs.nixlore.dev>
In-Reply-To: <279659@nixpkgs.nixlore.dev>
References: <279659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279659#issuecomment-1881787547
X-GitHub-Login: Ithvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue might be related to this hard coded path: https://github.com/labwc/labwc-tweaks/blob/1604f64cc62e4800ee04a6e1c323a48ee8140d83/stack-lang.c#L99

it seems like that xkeyboard_config provides this file
