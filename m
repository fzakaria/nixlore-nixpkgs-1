From: "tschai-yim" <tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt6 syncthingtray on GNOME is broken
Date: Tue, 12 Mar 2024 16:04:11 +0000
Message-ID: <295345.c1992012992@nixpkgs.nixlore.dev>
In-Reply-To: <295345@nixpkgs.nixlore.dev>
References: <295345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295345#issuecomment-1992012992
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly 8c8cf43fcd70b2ac61abe4d03af516d6b69b13ca the master parent commit of the breaking commit 3deaab7643f89048f2ac8e2382dcdb5e04f1bb87 also still has a half working Qt6 version even though [nothing of relevance for Linux](https://github.com/NixOS/nixpkgs/compare/8c8cf43fcd70b2ac61abe4d03af516d6b69b13ca...3deaab7643f89048f2ac8e2382dcdb5e04f1bb87) should have changed.
