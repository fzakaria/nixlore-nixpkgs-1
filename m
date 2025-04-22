From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: not reproductible because of LC_UUID
Date: Tue, 22 Apr 2025 09:29:59 +0000
Message-ID: <310964.c2820732188@nixpkgs.nixlore.dev>
In-Reply-To: <310964@nixpkgs.nixlore.dev>
References: <310964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310964#issuecomment-2820732188
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so it seems this is 'only' an instance of #396823 .

I have no strong preference on whether to leave this open until #396823 has been fixed or to close it. The advantage of closing this is so we don't create a bunch of essentially-duplicates of #396823, OTOH this having this open makes it easier to find the root cause when someone encounters this unreproducibility.

Any opinions?
