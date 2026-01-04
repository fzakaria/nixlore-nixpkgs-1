From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FIDO2 LUKS using systemd-cryptenroll is broken
Date: Sun, 04 Jan 2026 17:54:36 +0000
Message-ID: <329135.c3708290842@nixpkgs.nixlore.dev>
In-Reply-To: <329135@nixpkgs.nixlore.dev>
References: <329135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329135#issuecomment-3708290842
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funnily enough, I recall working on this tool specifically! I even may be at fault... I moved to Apple 2 years ago and now moved back to NixOS after I wanted to test out the Framework. Having it in my hands, and installed NixOS, the bugs became apparent. But I don't know how much of my stuff even got merged... I have to dive into this. From what I recall, I worked on a part that allowed multiple drives with the same FIDO2 key to be unlocked. Passwords were sent to both devices using a named pipe. But together with me there was a competing PR so it might be mine never got in after all. I'll dive more into this as well, but the prompts do not originate from any NixPkg I'm that far already. It must be a conflicting module of some kind.
