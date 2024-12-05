From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumafly: use dotnet sdk 9 as sdk 7 has been marked insecure
Date: Thu, 05 Dec 2024 06:19:43 +0000
Message-ID: <360640.c2519280429@nixpkgs.nixlore.dev>
In-Reply-To: <360640@nixpkgs.nixlore.dev>
References: <360640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360640#issuecomment-2519280429
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, changes LGTM but I'll test it later.

> It seems like I can only see the last commit.

That's what `--depth 1` does, it only dowloads the last commit which is useful if you don't need the previous history as it can save a lot of disk space, but in this case we need that :)
