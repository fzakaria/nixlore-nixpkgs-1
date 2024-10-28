From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrpc: 3.4.0 -> 3.5.0; add systemd user service
Date: Mon, 28 Oct 2024 16:23:02 +0000
Message-ID: <351774.c2442052855@nixpkgs.nixlore.dev>
In-Reply-To: <351774@nixpkgs.nixlore.dev>
References: <351774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351774#issuecomment-2442052855
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NotAShelf @Anomalocaridid It seems that running `arrpc` for a while (like some minutes) makes it un-killable even with `kill -9`. This makes the computer stuck at shutting down, which is pretty bad. Could you see whether you can reproduce the bug? I cannot find an issue for that in the upstream, but I am suspecting that this is a bug of newer Node versions.
