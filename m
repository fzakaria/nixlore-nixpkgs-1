From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Thu, 13 Jun 2024 17:08:32 +0000
Message-ID: <318511.c2166329180@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2166329180
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the change being a pragmatic, temporary measure to unbreak .NET, but I disagree with this being a permanent change like previously implied — much of the initial discussion was spent talking about how both forms are the same, which means there's no reason to change it back, right? (They're not)

When the dust settles and upstream implements measures to support the ñ properly, let's roll it back.
