From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita: No LADSPA plugins were found!
Date: Mon, 01 Jul 2024 23:39:44 +0000
Message-ID: <306410.c2201438889@nixpkgs.nixlore.dev>
In-Reply-To: <306410@nixpkgs.nixlore.dev>
References: <306410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306410#issuecomment-2201438889
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> edit: I got it to run by unsetting QT_PLUGIN_PATH, but no fonts appear

That's strange, appimage-run works for me. maybe you simply need to install more font packages?

> Again, using the appimage would be more of a workaround to the problem rather than a solution

I agree, it would be nice if this can be fixed. Upstream krita maintainer only officially support appimage release but it might worth a shot to file ticket there. They might be able to help someone who build krita from source on a more standard distro like Arch and can't get LADSPA to work
