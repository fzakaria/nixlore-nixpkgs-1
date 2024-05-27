From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plocate prints results twice with default configuration
Date: Mon, 27 May 2024 21:01:39 +0000
Message-ID: <281271.c2134043912@nixpkgs.nixlore.dev>
In-Reply-To: <281271@nixpkgs.nixlore.dev>
References: <281271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281271#issuecomment-2134043912
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we just take out the variable setting? It isn't needed for `mlocate` or `plocate`, and just causes this annoying behaviour. If it's needed for `locate`, maybe the setting could be made conditional.

It would be nice to get something done about it sooner rather than later. This issue has been open for 4 months now.
