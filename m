From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Mon, 06 May 2024 18:46:39 +0000
Message-ID: <307731.c2096685319@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2096685319
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > since the motivation of this PR is to fix upgrading failures
> 
> No, their problems also appear after rebooting. Next time maybe we'll go with a `stateVersion`.

> anything relying on polkit breaks

I was reverted back to dbus, polkit operations like pkexec and using polkit authentication with 1password do not work in Gnome, the authorization window does not pop up. Is this related?

I switched back to dbus-broker and am still experiencing the same issues
