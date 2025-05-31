From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 31 May 2025 09:26:03 +0000
Message-ID: <379731.c2924768493@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2924768493
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see now. What happened is alejandra ran on save, and nixfmt did not remove the extra line. I'll take care of it when I'm out of work, thanks for the heads up :)
