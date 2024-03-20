From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird fails to launch in unstable branch
Date: Wed, 20 Mar 2024 21:53:08 +0000
Message-ID: <281827.c2010706340@nixpkgs.nixlore.dev>
In-Reply-To: <281827@nixpkgs.nixlore.dev>
References: <281827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281827#issuecomment-2010706340
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmarmstrong1207 This is still an issue, though like @lunik1 I've just stopped mixing the stable and unstable channels. Thunderbird has so many dependencies I can't figure out what's impure. The curl bug is also peculiar, I can't tell what the issue is. From what I can tell, it _should_ be pulling curl from the derivation.
