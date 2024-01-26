From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite: polkit policy actions not registered
Date: Fri, 26 Jan 2024 10:09:39 +0000
Message-ID: <280826.c1911793583@nixpkgs.nixlore.dev>
In-Reply-To: <280826@nixpkgs.nixlore.dev>
References: <280826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280826#issuecomment-1911793583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added xdist to dulwich here https://github.com/NixOS/nixpkgs/pull/281170 . Let me see if we can just disable some tests as a speed up from 66s to 9s is quite good.
