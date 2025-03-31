From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop-source: init at 7.46.0
Date: Mon, 31 Mar 2025 19:37:34 +0000
Message-ID: <388586.c2767217193@nixpkgs.nixlore.dev>
In-Reply-To: <388586@nixpkgs.nixlore.dev>
References: <388586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388586#issuecomment-2767217193
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > I'm potentially open to re-licensing the code as MIT for usage in Nixpkgs, but I have to note that the update process is less than ideal in my package, since it requires regenerating the ringrtc dependencies file. I would be concerned about the package eventually ending up outdated and unmaintained.

I think getting a from-source build of `signal-desktop` is quite important, the current situation is less than ideal.

I'm willing to help out with maintaining this, if we improve the documentation on the updating process for all these packages, and which need to be kept in sync.
