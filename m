From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kstars
Date: Wed, 03 Apr 2024 07:30:36 +0000
Message-ID: <300227.c2033762753@nixpkgs.nixlore.dev>
In-Reply-To: <300227@nixpkgs.nixlore.dev>
References: <300227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300227#issuecomment-2033762753
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source of the problem is (also mentionned in a #281099 comment) a typo in the name of the latest version of kstars
 files (https://bugs.kde.org/show_bug.cgi?id=480853). 
There's now a 3.7.0 version out. So I'll suggest a new PR with this version, using the official source
