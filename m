From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frida-tools: hanging on ios devices
Date: Fri, 09 May 2025 14:59:06 +0000
Message-ID: <405535.c2866883758@nixpkgs.nixlore.dev>
In-Reply-To: <405535@nixpkgs.nixlore.dev>
References: <405535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405535#issuecomment-2866883758
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should specify in here, that it's `16.7.11` that doesn't work correctly for me. It outputs _NOTHING_, it just hangs. Also, ensure that the phone is plugged in _BEFORE_ you run the command. I'm able to run the command if the phone is disconnected, then I run `frida-ps -U`, wait for `Waiting for USB [...]`, then plug it in.

I have no clue what's causing this, if it's just my PC, and no way to debug it, as it doesn't seem to be any debug logs/verbose available for frida, yay.

EDIT: I'll be able to test suggestions Tuesday next week :)
