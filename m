From: "lunananananananana" <lunananananananana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: thunderbolt dock doesn't work on kernel 6.12.34
Date: Sun, 29 Jun 2025 10:39:16 +0000
Message-ID: <420730.c3016577346@nixpkgs.nixlore.dev>
In-Reply-To: <420730@nixpkgs.nixlore.dev>
References: <420730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420730#issuecomment-3016577346
X-GitHub-Login: lunananananananana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep, looks like it's the same bug, reloading the thunderbolt module with the dock connected makes it connect

and my hardware is a framework 16 (with the 7840HS) and an HP thunderbolt dock G4 120W

if I have the time I could try bisecting it later, no promises though as I've never done that before
