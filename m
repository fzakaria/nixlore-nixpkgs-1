From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Fri, 03 Jan 2025 13:37:19 +0000
Message-ID: <370468.c2569234113@nixpkgs.nixlore.dev>
In-Reply-To: <370468@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#issuecomment-2569234113
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works. Users need to fill arbitary cookieSecret into config.yaml, otherwise it will generate a new one automatically.

I'll make PR to upstream to change this behavior later. Maybe we can accept it into nixpkgs and wait for upstream's change?
