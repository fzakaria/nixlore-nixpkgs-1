From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsignal-ffi: 0.36.1 -> 0.39.2, mautrix-signal: unstable-2023-12-30 -> unstable-2024-01-30
Date: Sat, 03 Feb 2024 16:05:33 +0000
Message-ID: <285374.c1925368519@nixpkgs.nixlore.dev>
In-Reply-To: <285374@nixpkgs.nixlore.dev>
References: <285374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285374#issuecomment-1925368519
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > After that relaying was broken and I had to trigger a login to signal again (connect the matrix bot to the phone app).
> 
> Oh, so I'm not the only one who had this issue 😅 That was originally why I started the update, but then I realized that it didn't fix the issue, but since I had it working correctly, I decided to PR it anyways.

I guess it can be expected, since it's pre-release (the Go version of the bridge). If you want to have the pre-release in nixpkgs is not a question to ask since it's already there. If you want to upgrade it though (in case upgrades require the user to re-link and it was no something different going on there)... :shrug: 

I'll stay with this version since it seems to work better for me and the previous version does not like the updated database schema.

Thanks again. :+1:
