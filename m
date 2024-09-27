From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Fri, 27 Sep 2024 19:25:07 +0000
Message-ID: <342082.c2379919898@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2379919898
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I am not using NixOS stage1 (I do use LVM2 in bootscripts though) I can only easily say that LVM2 is not doing it without fd8/fd9 redirections present…

The redirection in stage1 looks like one half of some automagic…
