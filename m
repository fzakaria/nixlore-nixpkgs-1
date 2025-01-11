From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: imagemagick
Date: Sat, 11 Jan 2025 10:45:07 +0000
Message-ID: <372900.c2585200187@nixpkgs.nixlore.dev>
In-Reply-To: <372900@nixpkgs.nixlore.dev>
References: <372900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372900#issuecomment-2585200187
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build error looks like a duplicate of #371857. You're on the release channel, I take it? We should probably backport the fix.
