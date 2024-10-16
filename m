From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mozart 2 tk integration seems broken
Date: Wed, 16 Oct 2024 04:24:25 +0000
Message-ID: <348641.c2415702005@nixpkgs.nixlore.dev>
In-Reply-To: <348641@nixpkgs.nixlore.dev>
References: <348641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348641#issuecomment-2415702005
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out this is a Tcl/Tk issue parsing some .Xresources font specs, see for example https://github.com/thonny/thonny/issues/1426.

Removing complex font specs from .Xresources fixes the issue, so I'm closing this bug.
