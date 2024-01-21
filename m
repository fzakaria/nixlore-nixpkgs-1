From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sweet: 3.0 -> 4.0
Date: Sun, 21 Jan 2024 23:10:15 +0000
Message-ID: <282704.c1902797698@nixpkgs.nixlore.dev>
In-Reply-To: <282704@nixpkgs.nixlore.dev>
References: <282704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282704#issuecomment-1902797698
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the changes look good, I think this is a bit too many different things to put into a single commit. It would be nice if you could at least split the parts that update the package from the parts that clean up the package. Consider adding yourself as a maintainer in a separate commit as well.
