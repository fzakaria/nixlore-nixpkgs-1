From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DELETE THIS WRONG ISSUE IF POSSIBLE
Date: Sat, 15 Feb 2025 13:33:01 +0000
Message-ID: <382266.c2660927716@nixpkgs.nixlore.dev>
In-Reply-To: <382266@nixpkgs.nixlore.dev>
References: <382266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382266#issuecomment-2660927716
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Try to add an user to the `hardinfo2` group.
> 2. Try to enable & start the `hardinfo2.service` unit file

How exactly are you doing this?
How did you configure hardinfo2, what's the NixOS module you wrote?

If you just added it to `environment.systemPackages`, that won't work (and that's not a bug, either).
