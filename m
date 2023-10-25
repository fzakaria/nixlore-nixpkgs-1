From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: complement buildInputs
Date: Wed, 25 Oct 2023 15:39:15 +0000
Message-ID: <261742.c1779557531@nixpkgs.nixlore.dev>
In-Reply-To: <261742@nixpkgs.nixlore.dev>
References: <261742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261742#issuecomment-1779557531
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is a lot of new dependencies just for sddm. I suggest to make the installation of sddm optional. What do you think, @Cryolitia ?

Thanks for your time firstly. 

I absolutely support it. I have noticed that you had done a lot of work after this PR. Is it already solved?

I noticed that you used `propagatedUserEnvPkgs` instead of `buildInputs` in https://github.com/NixOS/nixpkgs/pull/262552/files#diff-cbca472085afa11e13fe20c7ecd21fd62798afa6f1e11a44f34636150b0a9fc4R85 . But I have trouble to understand and could found little description about `propagatedUserEnvPkgs`, could you please explain it to me if you have time, I would appriciate it with honor.
