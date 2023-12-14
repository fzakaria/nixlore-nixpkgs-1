From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Thu, 14 Dec 2023 18:54:51 +0000
Message-ID: <274220.c1856410391@nixpkgs.nixlore.dev>
In-Reply-To: <274220@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#issuecomment-1856410391
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the common solution is to run an extra `preInstall` step:

https://github.com/NixOS/nixpkgs/blob/fd7914c96f7c006047e0154dd239aa2396478094/doc/languages-frameworks/python.section.md?plain=1#L1684-L1689
