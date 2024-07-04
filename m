From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espeak-ng: disable mbrola by default because it is very big
Date: Thu, 04 Jul 2024 11:28:45 +0000
Message-ID: <261281.c2208738344@nixpkgs.nixlore.dev>
In-Reply-To: <261281@nixpkgs.nixlore.dev>
References: <261281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261281#issuecomment-2208738344
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have mixed feeling about this, this does improve sound quality. But enabling this manually by a override would mean building firefox and other packages locally again...

I'd like to propose adding a `firefoxMinimal` which can also be built by Hydra. That would have mbrola disabled.
