From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: botan3
Date: Thu, 08 Aug 2024 20:26:33 +0000
Message-ID: <333114.c2276596091@nixpkgs.nixlore.dev>
In-Reply-To: <333114@nixpkgs.nixlore.dev>
References: <333114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333114#issuecomment-2276596091
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comprehensive answer! 

If you are comfortable trying a version from a PR, the linked PR might be the fix necessary. Otherwise… eventually OfBorg will build it on Darwin and in case of success the fix will get to the channel (in a few days after merge, I think, but it depends on luck a bit)

Update: First try was wrong, but now I see that I have missed a subtlety. Trying again.
