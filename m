From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kmscon display frozen
Date: Thu, 20 Feb 2025 12:14:39 +0000
Message-ID: <327638.c2671324389@nixpkgs.nixlore.dev>
In-Reply-To: <327638@nixpkgs.nixlore.dev>
References: <327638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327638#issuecomment-2671324389
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have patched kmscon (prevents hang on logout), however, I figured it might not be enough (still some bugs to rough out.)

Check out my pr, see if it fixes your issues: https://github.com/NixOS/nixpkgs/pull/383631
