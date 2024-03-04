From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Mon, 04 Mar 2024 07:53:09 +0000
Message-ID: <290808.c1975924003@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1975924003
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pcasaretto Thanks for your efforts! I invited you to [my fork](https://github.com/rollf/nixpkgs). Could you share your achievements so far within the `corretto-macos` branch? This way, we have a common understanding.

One thing I have thought about: What about not forwarding, say, `openjdk11` from `corretto11.nix` to `mk-corretto.nix` but directely using `zulu11` if on Darwin?
