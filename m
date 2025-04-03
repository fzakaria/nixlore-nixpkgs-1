From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbytesize: fix unreproducible builds by compiling .pyc files in the build phase
Date: Thu, 03 Apr 2025 08:40:01 +0000
Message-ID: <395486.c2774906401@nixpkgs.nixlore.dev>
In-Reply-To: <395486@nixpkgs.nixlore.dev>
References: <395486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395486#issuecomment-2774906401
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also will you like me to make this changes in my current pr or we should stick with postInstall?. The latter feels cleaner to me. :)

I agree - good to understand the phases better but in this case the added complexity doesn't seem worth it.
