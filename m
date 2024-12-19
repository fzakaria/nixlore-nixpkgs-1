From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape-extensions.inkstitch: init at 3.1.0
Date: Thu, 19 Dec 2024 13:52:33 +0000
Message-ID: <358993.c2554109155@nixpkgs.nixlore.dev>
In-Reply-To: <358993@nixpkgs.nixlore.dev>
References: <358993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358993#issuecomment-2554109155
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000: The cruft I've been complaining about mostly relates to since-removed electron, inkscape 1.3.2 bundling inkex 1.3.1 (still, wtf), and inkstitch doing dirty, dirty tinkering with the python path.

For Inkscape 1.4 I expect only the invocation to maybe be relevant, but I have not checked. (Some parts of inkstitch assume the source files to be stand-alone bundled python scripts, and others may consider the source directory writeable.)

We might have to check manually on updates though, as upstream inkstitch used pinned, non-release versions of libraries in the past.
