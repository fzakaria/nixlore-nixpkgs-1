From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torch: mark as broken on x86_64-darwin
Date: Thu, 02 Jan 2025 17:33:58 +0000
Message-ID: <370299.c2568128288@nixpkgs.nixlore.dev>
In-Reply-To: <370299@nixpkgs.nixlore.dev>
References: <370299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370299#issuecomment-2568128288
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fine by me, but the error looks like it just needs another `-Wno-error`:
> 
> Is it me or the specific `-Wno-error` to add is unclear ?

I think it's `-Wno-error=vla-cxx-extension` to keep the warning but not treat it as an error, and `-Wno-vla-cxx-extension` to disable the warning
