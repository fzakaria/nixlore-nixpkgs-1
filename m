From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg session fails to launch, probably due to mesa 24.2.1 -> 24.2.2 update
Date: Fri, 20 Sep 2024 07:40:17 +0000
Message-ID: <342763.c2363037001@nixpkgs.nixlore.dev>
In-Reply-To: <342763@nixpkgs.nixlore.dev>
References: <342763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342763#issuecomment-2363037001
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you think it's due to the mesa update, you could try to just revert that update on the commit that fails for you.  (much less work than a full bisect)
