From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switching to apparmor.enable = true fails
Date: Wed, 20 Dec 2023 16:43:15 +0000
Message-ID: <275590.c1864801599@nixpkgs.nixlore.dev>
In-Reply-To: <275590@nixpkgs.nixlore.dev>
References: <275590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275590#issuecomment-1864801599
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you set:

    security.apparmor.enable = true;
