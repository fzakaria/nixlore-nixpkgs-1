From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS Studio crash at launch
Date: Mon, 30 Dec 2024 14:37:31 +0000
Message-ID: <369061.c2565563942@nixpkgs.nixlore.dev>
In-Reply-To: <369061@nixpkgs.nixlore.dev>
References: <369061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369061#issuecomment-2565563942
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this is a duplicate of https://github.com/NixOS/nixpkgs/issues/368440.

Though it's also caused by obs-studio using ffmpeg-full which it really shouldn't: https://github.com/NixOS/nixpkgs/issues/271863.

I haven't gotten around to doing that yet though.
