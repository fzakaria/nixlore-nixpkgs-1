From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 125.0.3 does not change cursor when hovering hyperlinks
Date: Fri, 24 May 2024 16:31:06 +0000
Message-ID: <312986.c2129951519@nixpkgs.nixlore.dev>
In-Reply-To: <312986@nixpkgs.nixlore.dev>
References: <312986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312986#issuecomment-2129951519
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I experience this bug, and I have for a while! I've given up trying to root cause it. I think it has _something_ to do with `environment.pathsToLink`, since it first showed up when I started trying to make a minimal GNOME environment.
