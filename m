From: "lispcat" <lispcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Mon, 23 Dec 2024 07:49:07 +0000
Message-ID: <274554.c2559092502@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-2559092502
X-GitHub-Login: lispcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was stuck on this for days but the cause of the issue for me was a sneaky little
`export GTK_THEME="<a theme that's not installed>"`
in my ~/.zprofile
