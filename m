From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makejinja: 2.6.2 -> 2.7.2
Date: Thu, 26 Dec 2024 10:02:27 +0000
Message-ID: <367762.c2562390279@nixpkgs.nixlore.dev>
In-Reply-To: <367762@nixpkgs.nixlore.dev>
References: <367762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367762#issuecomment-2562390279
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, makes sense. Should I use the GitHub releases page as the changelog?

I think the usual was it's done is that you use the changelog file if possible and fall back to the release page if that's not present.

In this case, since there's a changelog file, you'd use this:
`https://github.com/mirkolenz/makejinja/blob/${src.rev}/CHANGELOG.md`
