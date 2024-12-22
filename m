From: "SEIAROTg" <SEIAROTg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goshs: init at 1.0.2
Date: Sun, 22 Dec 2024 02:16:49 +0000
Message-ID: <366872.c2558302917@nixpkgs.nixlore.dev>
In-Reply-To: <366872@nixpkgs.nixlore.dev>
References: <366872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366872#issuecomment-2558302917
X-GitHub-Login: SEIAROTg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasew 

> Just for curiosity sake, what this does that rclone doesn't do?

I was really looking for a really simple file upload portal but it turns out surprisingly hard.
- `filestash`, `projectsend`: too heavy.
- `rclone serve`, `simple-http-server`, etc.: no web ui for upload.
- `jirafeau`, `privatebin`, most pastebin-alikes: can't upload multiple files.
- `psitransfer`: files have to expire.
- `linx-server`: modifies file name (underscore, case).

This is the only thing works for me so far (except it doesn't handle file timestamp but nor does most alternatives I've seen so far).
