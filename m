From: "josvazg" <josvazg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lima not supporting vz in Mac - works when compiled manually
Date: Thu, 03 Oct 2024 06:52:53 +0000
Message-ID: <346006.c2390656390@nixpkgs.nixlore.dev>
In-Reply-To: <346006@nixpkgs.nixlore.dev>
References: <346006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346006#issuecomment-2390656390
X-GitHub-Login: josvazg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a nix newbie, I can't figure out why the `xcbuild` package choses an old version of Mac SDK libraries. The way it is written, the wrapper mentioned would work if if was compiled with a version 13 or later of the SDK. But I cannot figure out why it is using older libraries.
There [original repo that package is based from is archived in GH](https://github.com/facebookarchive/xcbuild/tree/dbaee552d2f13640773eb1ad3c79c0d2aca7229c), which is problematic, but not sure is fatal.
