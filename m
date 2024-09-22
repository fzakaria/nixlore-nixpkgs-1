From: "Zhaith-Izaliel" <Zhaith-Izaliel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apostrophe doesn't render LaTeX blocks in Preview
Date: Sun, 22 Sep 2024 21:10:21 +0000
Message-ID: <338968.c2366966248@nixpkgs.nixlore.dev>
In-Reply-To: <338968@nixpkgs.nixlore.dev>
References: <338968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338968#issuecomment-2366966248
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean by that? 

If I understand correctly, you're saying this might be happening due to the file being stored in `/tmp` right?
However Apostrophe exhibits this behavior with files already saved in a directory outside of `/tmp` (e.g. in `$HOME/Documents/test.md`)

Can you reproduce the behavior?
