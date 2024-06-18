From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ophcrack-gui: init at 3.8.0
Date: Tue, 18 Jun 2024 21:17:38 +0000
Message-ID: <290496.c2176991641@nixpkgs.nixlore.dev>
In-Reply-To: <290496@nixpkgs.nixlore.dev>
References: <290496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290496#issuecomment-2176991641
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > you can still have two attributes, my comment is about code duplication between the two
> 
> What do you think? the Ophcrack gui is also needed by another package.

I am not sure I understand the question. My comment is about code duplication between GUI and CLI derivations. you can still have two seperate derivations, just reuse some of common attributes, eg `src` is same
