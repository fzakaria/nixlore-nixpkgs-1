From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sun, 01 Jun 2025 21:40:05 +0000
Message-ID: <379731.c2927939648@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2927939648
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can add assertions for that.

I added a warning in case both these options are set at the same time. Let me know your thoughts, I'm sure the wording can be improved, and I'm actually unsure how the priority would work (i.e. which of these modules will write last in `/etc/profile`), but intuitively, I assume whichever option gets evaluated last per `evalModules` will take priority.
