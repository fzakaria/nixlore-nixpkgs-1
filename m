From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Tue, 19 Dec 2023 19:39:46 +0000
Message-ID: <275484.c1863369489@nixpkgs.nixlore.dev>
In-Reply-To: <275484@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#issuecomment-1863369489
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In which cases would you not want to add that config line? If it's always the same (which it looks like here), how about adding an `advertiseHttp3` option or some such that adds it?
