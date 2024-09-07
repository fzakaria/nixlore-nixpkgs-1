From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk-rs: 0.4.3 -> 0.5.1
Date: Sat, 07 Sep 2024 21:28:48 +0000
Message-ID: <340311.c2336457111@nixpkgs.nixlore.dev>
In-Reply-To: <340311@nixpkgs.nixlore.dev>
References: <340311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340311#issuecomment-2336457111
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to link my device but I got the following error:
> 
> ```
> Error: failed to provision device: Service error: Unexpected response: HTTP 409
> 
> Caused by:
>     0: Service error: Unexpected response: HTTP 409
>     1: Unexpected response: HTTP 409
> ```

This was fixed in 0.5.1. Are you sure you're executing the built binary and not the old 0.4.3 binary?
