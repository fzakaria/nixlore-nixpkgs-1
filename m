From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: trueseeing
Date: Mon, 15 Jan 2024 20:54:04 +0000
Message-ID: <281164.c1892754362@nixpkgs.nixlore.dev>
In-Reply-To: <281164@nixpkgs.nixlore.dev>
References: <281164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281164#issuecomment-1892754362
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue with mitmproxy and found this issue because you've mentioned it here. ~git bisect for mitmproxy pointed to this commit for me: 9490738be7b6a33844e4faf192f168bb755539e6~

Edit: apologies, I used git bisect wrongly. The first bad commit seems to be e7b611e59d74da47047dee062aec1c50ac0823ca.
