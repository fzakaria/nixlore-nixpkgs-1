From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: oneapi version support?
Date: Wed, 17 Jul 2024 19:46:14 +0000
Message-ID: <327999.c2234113633@nixpkgs.nixlore.dev>
In-Reply-To: <327999@nixpkgs.nixlore.dev>
References: <327999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327999#issuecomment-2234113633
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that oneapi support appears to be a good idea, especially given the (admittedly unlikely) possibility of wider industry adoption by amd and nvidia. However, given my lack of access to a supported device for testing, combined with oneapi support being quite new in ollama, possibly being incomplete or buggy for now, as well as my lack of experience with oneapi at the moment, I wouldn't expect oneapi support particularly soon in nix; it'll probably be at least a couple weeks.

If you can help with testing, or want to open a pull request, I'd be happy to work together with you to add support sooner than I'd be able to do myself.
