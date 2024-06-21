From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins: add RuntimeDirectory
Date: Fri, 21 Jun 2024 23:05:36 +0000
Message-ID: <321620.c2183564637@nixpkgs.nixlore.dev>
In-Reply-To: <321620@nixpkgs.nixlore.dev>
References: <321620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321620#issuecomment-2183564637
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although upstream also uses systemd-tmpfilse to manage the directory shouldn't `RuntimeDirectory=jenkins` in the service unit essentially do the same thing?  https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=
