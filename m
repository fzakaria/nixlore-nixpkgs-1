From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: 5.1.1 -> 5.1.2
Date: Sun, 17 Dec 2023 11:12:09 +0000
Message-ID: <273640.c1859140839@nixpkgs.nixlore.dev>
In-Reply-To: <273640@nixpkgs.nixlore.dev>
References: <273640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273640#issuecomment-1859140839
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that if the timestamp doesn't exist, Web Archive will return the closest snapshot. We had this in previous updates and it never caused any issues afaIk.
