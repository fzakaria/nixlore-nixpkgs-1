From: "RegularTetragon" <RegularTetragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: posting
Date: Mon, 28 Oct 2024 17:08:52 +0000
Message-ID: <351936.c2442160900@nixpkgs.nixlore.dev>
In-Reply-To: <351936@nixpkgs.nixlore.dev>
References: <351936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351936#issuecomment-2442160900
X-GitHub-Login: RegularTetragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a python package. The default way to install this is through uv or pipx. I tried to package this myself as a flake but couldn't work out the version constraints, or get the textual-autocomplete dependency fixed at all. Textual-autocomplete may need to be packaged separately to get this to work.
