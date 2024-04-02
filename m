From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use dbus broker per default
Date: Tue, 02 Apr 2024 21:41:49 +0000
Message-ID: <299476.c2033147301@nixpkgs.nixlore.dev>
In-Reply-To: <299476@nixpkgs.nixlore.dev>
References: <299476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299476#issuecomment-2033147301
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one issue is that the dbus package has `teams.freedesktop.members` as maintainers, whilst `dbus-broker` only has one maintainer in nixpkgs. I know there are bunch of people that are always helping out, but having sufficient enough of people who are willing to jump/maintain such a critical component would be important before switching to default.
