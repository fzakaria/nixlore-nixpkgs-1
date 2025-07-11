From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: Allow for building games with other dotnet versions
Date: Fri, 11 Jul 2025 10:51:58 +0000
Message-ID: <423252.c3061780598@nixpkgs.nixlore.dev>
In-Reply-To: <423252@nixpkgs.nixlore.dev>
References: <423252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423252#issuecomment-3061780598
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can create a different issue for this if you want, but Godot seems to be unable to load shared libraries and extensions.

That sounds like maybe the same thing as #423915.  If you have examples of extensions which could potentially be tested in nixpkgs, it would be useful to post them on there.

Also, if you're interested in using godot from nixpkgs in the future, you might want to take a look at #403631.
