From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Towards a conflict free python build-system
Date: Thu, 25 Jan 2024 08:56:41 +0000
Message-ID: <283695.c1909689041@nixpkgs.nixlore.dev>
In-Reply-To: <283695@nixpkgs.nixlore.dev>
References: <283695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283695#issuecomment-1909689041
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it, it seems like doing some reference scanning on `$out` to detect conflicts could be a better solution. What would be a good way to implement that?
