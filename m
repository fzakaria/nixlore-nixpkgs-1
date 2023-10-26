From: "dmytrokyrychuk" <dmytrokyrychuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.5.1 -> 2.7.1
Date: Thu, 26 Oct 2023 19:08:41 +0000
Message-ID: <263247.c1781746039@nixpkgs.nixlore.dev>
In-Reply-To: <263247@nixpkgs.nixlore.dev>
References: <263247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263247#issuecomment-1781746039
X-GitHub-Login: dmytrokyrychuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the autoPatchelfHook issue at #113930. Since autoPatchelfHook is no longer used, I will remove the platform restriction.
