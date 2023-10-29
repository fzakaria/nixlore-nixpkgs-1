From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-azure-cli
Date: Sun, 29 Oct 2023 22:29:54 +0000
Message-ID: <263510.c1784248435@nixpkgs.nixlore.dev>
In-Reply-To: <263510@nixpkgs.nixlore.dev>
References: <263510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263510#issuecomment-1784248435
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for those clarifications and appreciating a lot your help in fixing all this @mdarocha 
However, we can't really make sure that those tests won't break again, unless we pin a patch on those ? And this is what you've done in your fix PR.

I'll be trying the latest release 2.53.1 with the dependencies cleanup.
