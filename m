From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openexr 3
Date: Sun, 07 Jan 2024 13:19:42 +0000
Message-ID: <279061.c1880058394@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061#issuecomment-1880058394
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, I don't have a strong opinion.
I'm going to rework this to not remove openexr 2 but instead upgrade all occurances to openexr 3 where supported (and in some instances where the application is no longer maintained but there is a patch available, I would also apply that).
