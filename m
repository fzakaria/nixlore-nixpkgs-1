From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: Build remote server
Date: Wed, 01 Jan 2025 23:04:58 +0000
Message-ID: <366966.c2567175094@nixpkgs.nixlore.dev>
In-Reply-To: <366966@nixpkgs.nixlore.dev>
References: <366966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366966#issuecomment-2567175094
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Building the server on the NixOS machine that runs the Zed GUI has little value.
> 
> Does the version need to be the same?
> 
> I think I had problems using ssh with zed-editor when the version didn't match.

I'll test that tomorrow using 0.166.2 from #370017 as server and 0.167.1 as client (and vice versa).
