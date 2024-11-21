From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx-greemdev: init at 1.2.76
Date: Thu, 21 Nov 2024 14:56:52 +0000
Message-ID: <353897.r2451747182@nixpkgs.nixlore.dev>
In-Reply-To: <353897@nixpkgs.nixlore.dev>
References: <353897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353897#pullrequestreview-2451747182
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking good so far.

Remaining bits:

1. fix formatting
2. address the question comments
3. change the update script to work for the greemdev/ryujinx repo and point to the right files & build target or remove it

Also before we merge this just double check people are happy maintaining this.

Since this is an additional package and not changing the og one (as I've covered in the comments earlier) I'm happy to also maintain this one
