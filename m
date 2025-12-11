From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Thu, 11 Dec 2025 13:26:00 +0000
Message-ID: <387072.c3641923707@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-3641923707
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like there is a lot of confusion to use a space between hook and the command like e.g:
```
runHook preInstall

<command>

runHook postInstall
```
One good example of this is at this https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2607879244
