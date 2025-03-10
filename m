From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] art: 1.24.2 -> 1.25.3.1
Date: Mon, 10 Mar 2025 13:43:37 +0000
Message-ID: <388366.c2710643999@nixpkgs.nixlore.dev>
In-Reply-To: <388366@nixpkgs.nixlore.dev>
References: <388366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388366#issuecomment-2710643999
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just thought I would mention it here also, some other work that should be done for this package is to add an option or something to support the [image format plugins by bundling python with the required libraries](https://github.com/artpixls/ART-imageio) installed.

I am happy to implement this but does @paperdigits have any suggestions on how to go about it? Should I make an option like `programs.art.enableImageFormatPlugins` or should I just have a boolean you can set on the package (or both?). Happy to implement but figured i'd throw my thought out there to get any feedback when I move ahead for it.

This work will also lay the groundwork for eventually also adding support for the [agx-emulsion](https://github.com/andreavolpato/agx-emulsion) film simulation (which requires installing the package into the python environment also) eventually, though I am not even sure how to begin packaging that, because it's a bit rough at the moment. I did get it working on my local machine with a dev shell, but it's hacky and not pure.
