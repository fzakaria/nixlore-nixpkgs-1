From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cozy
Date: Sun, 25 Feb 2024 16:27:04 +0000
Message-ID: <291085.c1962991142@nixpkgs.nixlore.dev>
In-Reply-To: <291085@nixpkgs.nixlore.dev>
References: <291085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291085#issuecomment-1962991142
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like patch https://github.com/geigi/cozy/pull/762 needs to be merged in.

As per the description at the top of that PR, it looks like a temporary workaround for you would be to use `gsettings` to set a _valid_ last-launched-version so that it could calculate the correct thing to put in the 'What's new' window (e.g. set it to 1.2.0?)
