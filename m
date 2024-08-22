From: "hyperparabolic" <hyperparabolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet - use lib.mkDefault for GTK theme options
Date: Thu, 22 Aug 2024 18:41:08 +0000
Message-ID: <335889.c2305408178@nixpkgs.nixlore.dev>
In-Reply-To: <335889@nixpkgs.nixlore.dev>
References: <335889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335889#issuecomment-2305408178
X-GitHub-Login: hyperparabolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think users should switch to using the new `programs.regreet.{cursorTheme,font,iconTheme,theme}.*` options instead of adding `mkDefault` here.
> 
> Why do we have explicit options for freeform modules? Those should be moved into the settings type.

Yeah, I think I'd probably prefer just documenting the `programs.regreet.GTK.*` options over this, but I didn't want to stomp all over somebody's effort, and I'm honestly not sure what's most idiomatic. I'd defer to you on that.

I don't really mind however this is done. I just don't think a module should conflict with itself and its own existing use.
