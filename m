From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pinchflat
Date: Thu, 10 Apr 2025 08:16:03 +0000
Message-ID: <351127.c2791939995@nixpkgs.nixlore.dev>
In-Reply-To: <351127@nixpkgs.nixlore.dev>
References: <351127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351127#issuecomment-2791939995
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great to hear that it's working now for you.

Was the activation script actually necessary? At least for me, once it had the permissions, pinchflat was able to create its media dir without issue.

Maybe a static user would be the best option for pinchflat. I am not really certain about when that is encouraged/discouraged in nixpkgs. But I think I will put some additional time into figuring out if this can not also be done with the DynamicUser first.
