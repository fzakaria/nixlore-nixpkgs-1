From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Alacritty 0.13.0 on x86_64-darwin
Date: Tue, 09 Jan 2024 21:09:31 +0000
Message-ID: <279778.c1883795914@nixpkgs.nixlore.dev>
In-Reply-To: <279778@nixpkgs.nixlore.dev>
References: <279778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279778#issuecomment-1883795914
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s failing because `NSPasteboardTypeFileURL` requires a newer SDK. Using the 11.0 SDK should fix the problem.
