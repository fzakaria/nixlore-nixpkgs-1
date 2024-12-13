From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: init at 2.18.0
Date: Fri, 13 Dec 2024 13:44:23 +0000
Message-ID: <358030.c2541496503@nixpkgs.nixlore.dev>
In-Reply-To: <358030@nixpkgs.nixlore.dev>
References: <358030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358030#issuecomment-2541496503
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what's causing the build failure

I think it was caused by something in master branch, I believe ofborg will eval against the merged code with this PR and current master.

Ofborg-evail succeed after another try.

> I think maybe you are right and it is best to restrict to linux

Since qbittorrent and qbittorrent-nox are also available on darwin, I think we should also make vuetorrent available on darwin too.
