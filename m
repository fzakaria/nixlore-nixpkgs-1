From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuitime: init at 1.0.1
Date: Wed, 09 Jul 2025 15:10:31 +0000
Message-ID: <423674.c3053023412@nixpkgs.nixlore.dev>
In-Reply-To: <423674@nixpkgs.nixlore.dev>
References: <423674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423674#issuecomment-3053023412
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO if you are happy with clock-rs it's best not to overload nixpkgs. The PR can be closed and the code reused by someone else. It doesn't seem hard to package either.
> 
> If you prefer tuitime, I would say it's ok (it has more stars than clock-rs which is maybe not a great metric but still) since you've set yourself as maintainer and you are a trustworthy maintainer ;)

I think you're right! `clock-rs` will do the job for sure.
