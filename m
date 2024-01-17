From: "Jackaed" <Jackaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL driver failure on unstable after update
Date: Wed, 17 Jan 2024 21:27:57 +0000
Message-ID: <281009.c1896818301@nixpkgs.nixlore.dev>
In-Reply-To: <281009@nixpkgs.nixlore.dev>
References: <281009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281009#issuecomment-1896818301
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue seems to still persist. The last version of mesa that I can confirm works as expected is 23.1.9. Mesa 23.3.3 does not work, meaning that it is one of these three commits which has caused the issue:
https://github.com/NixOS/nixpkgs/commit/abd1d7f93319df76c6fee7aee7ecd39ec6136d62
https://github.com/NixOS/nixpkgs/commit/436745338e7f794bd8807beb6fa62dbecda768b7
https://github.com/NixOS/nixpkgs/commit/8d214b9574efe2be28374ba11599ccd86b8fb401

Please could this be addressed ASAP? I essentially can't update until this gets fixed.
