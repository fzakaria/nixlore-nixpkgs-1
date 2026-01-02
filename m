From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FIDO2 LUKS using systemd-cryptenroll is broken
Date: Fri, 02 Jan 2026 21:41:56 +0000
Message-ID: <329135.c3706272958@nixpkgs.nixlore.dev>
In-Reply-To: <329135@nixpkgs.nixlore.dev>
References: <329135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329135#issuecomment-3706272958
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the exact same issue, I do manage to unlock my drive using fido2 by randomly pressing and removing the key and entering the pin. It's certainly not ideal, but I haven't found a fix yet...

Edit: Looks like during my randomly (un)plugging, I found the following:

The first prompt is "Please enter FIDO2 token" or something like that. I enter my pin, I press enter, press the consent button on the key, then unplug, then "Please enter Security Key Token" (something like that, I forgot to take a photo and don't fully remember the prompts) arrives, which is where I repeat the steps of entering the pin, pressing the consent button on the key.

It's really strange that there are 2 separate prompts that both say something different.
