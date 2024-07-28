From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: remove shadow dependency
Date: Sun, 28 Jul 2024 11:02:35 +0000
Message-ID: <317786.c2254475311@nixpkgs.nixlore.dev>
In-Reply-To: <317786@nixpkgs.nixlore.dev>
References: <317786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317786#issuecomment-2254475311
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review request, however as I am not knowledgeable in this topic, I am not confident that replacing this with a dummy package won't cause any issues. 

If in future the package ends up relying more on this dependency, this change would break the package then. 

I'll let others handle this.
