From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: don't install examples due to broken symlinks
Date: Thu, 06 Feb 2025 20:53:05 +0000
Message-ID: <379889.r2599901665@nixpkgs.nixlore.dev>
In-Reply-To: <379889@nixpkgs.nixlore.dev>
References: <379889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379889#pullrequestreview-2599901665
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the correct solution. The broken symlinks are in `share/examples`. I think we should either remove the broken symlinks (e.g. replace with empty files?) or maybe even the full examples directory?
