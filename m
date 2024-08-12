From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: 2.7.4 -> 2.8.0
Date: Mon, 12 Aug 2024 18:19:17 +0000
Message-ID: <325590.c2284643508@nixpkgs.nixlore.dev>
In-Reply-To: <325590@nixpkgs.nixlore.dev>
References: <325590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325590#issuecomment-2284643508
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's an invisible "Connection Failed" message.

Yeah I got that too, but before that I also shortly got a message telling me to install `glib-networking`. So I added that to the `buildInputs` and now it's working.

Still not super sure how webkit is being linked exactly, but this seems to do the trick.
