From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: clean up wrapper, add options and format
Date: Thu, 20 Jun 2024 07:21:14 +0000
Message-ID: <321076.c2179990203@nixpkgs.nixlore.dev>
In-Reply-To: <321076@nixpkgs.nixlore.dev>
References: <321076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321076#issuecomment-2179990203
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@XYenon As a new user, I expect things to work out of the box without me having to configure anything. Also, looking at the history of that config file, `exiftool` has always been there, so I don't think it's likely to change in the future.

That being said, if you still don't want to add it, how about adding an `extraPackages` option, instead?

That way, users will easily be able to simply add the tools they need to the wrapper.
