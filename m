From: "droidmonkey" <droidmonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add KeePassXC program settings
Date: Sat, 15 Feb 2025 05:21:07 +0000
Message-ID: <262631.c2660748646@nixpkgs.nixlore.dev>
In-Reply-To: <262631@nixpkgs.nixlore.dev>
References: <262631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262631#issuecomment-2660748646
X-GitHub-Login: droidmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend patching out the warning. That's an easy win, it's been there for over 7 years and isn't going anywhere. NixOS is the only setup where a read only config is the norm and expected by users.
