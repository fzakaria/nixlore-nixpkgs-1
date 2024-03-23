From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Sat, 23 Mar 2024 11:22:24 +0000
Message-ID: <298023.c2016458422@nixpkgs.nixlore.dev>
In-Reply-To: <298023@nixpkgs.nixlore.dev>
References: <298023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298023#issuecomment-2016458422
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devusb Thanks for your help.
Indeed, looks like pinning python-dateutil to 2.8.2 is a resolution: https://github.com/NixOS/nixpkgs/pull/296007/files
Yes, I added the fix in my upgrade PR.
