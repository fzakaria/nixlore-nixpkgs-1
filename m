From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Wed, 23 Apr 2025 08:50:01 +0000
Message-ID: <396769.c2823538799@nixpkgs.nixlore.dev>
In-Reply-To: <396769@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#issuecomment-2823538799
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the repository, this does not seem to produce any binaries and is just a Rust crate? I could assume you are packaging this for the Blender addon mentioned in their repo, but this does not seem to exist yet?

So it will definitely produce a binary. Cargo always produces binaries. The legitimate question is, of course, whether bevy_skein is executable. To be honest, I don't think so! I think I thought at the time that blender liked pre-built packages and that's why I submitted it. It's probably not that useful after all, since cargo works fundamentally differently compared to python, for example. :D Maybe we don't need `bevy_skein` after all.
