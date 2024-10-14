From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: fails to launch
Date: Mon, 14 Oct 2024 14:42:43 +0000
Message-ID: <348345.c2411466977@nixpkgs.nixlore.dev>
In-Reply-To: <348345@nixpkgs.nixlore.dev>
References: <348345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348345#issuecomment-2411466977
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be reproducible upstream if their Flatpak uses Flutter 3.24. We're using the prebuilt engine here so we don't have much control over it. I've looked over upstream's issue tracker and this has happened in the past before for them but there could be a potential issue which is the same as this one.

> Localsend was updated to an unstable version last week.

Flutter 3.24 is actually from the stable channel from Flutter.
