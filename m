From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use dbus broker per default
Date: Tue, 07 May 2024 16:11:19 +0000
Message-ID: <299476.c2098822905@nixpkgs.nixlore.dev>
In-Reply-To: <299476@nixpkgs.nixlore.dev>
References: <299476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299476#issuecomment-2098822905
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it's cool that there is another implementation that works well enough to be considered the default, I'd like to question the decision to switch the default.

I'm not tied to regular dbus but so far I have not seen a reason for switching other than "the cool kids are doing it too".

The only upsides brought up so far were that it's faster/more efficient but I don't think I was ever even close to hitting a performance bottleneck on plain old `dbus`.  
Dbus as a general concept is simply not a performance critical-thing; even a human could keep up with the traffic going over it. In such cases I'd prefer reliability over speed as a general rule and I've yet to see data that suggests dbus-broker is more reliable than the plain old dbus implementation used for the better part of two decades. I don't think I've ever had an issue with the the dbus server itself.

Are there any benefits to dbus-broker other than that it's faster and newer?
