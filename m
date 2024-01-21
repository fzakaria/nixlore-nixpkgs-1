From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird fails to launch in unstable branch
Date: Sun, 21 Jan 2024 08:57:19 +0000
Message-ID: <281827.c1902559386@nixpkgs.nixlore.dev>
In-Reply-To: <281827@nixpkgs.nixlore.dev>
References: <281827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281827#issuecomment-1902559386
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes you get issues when you mix significantly different versions of OS and packages.  Usually it's triggered by impurities like OpenGL/mesa or some other plugin mechanisms.  Upstream devs typically assume that all "visible" package versions are consistent...
