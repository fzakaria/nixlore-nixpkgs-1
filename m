From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: bump the default 11 -> 12
Date: Mon, 27 Nov 2023 15:16:45 +0000
Message-ID: <269639.c1828034492@nixpkgs.nixlore.dev>
In-Reply-To: <269639@nixpkgs.nixlore.dev>
References: <269639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269639#issuecomment-1828034492
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Catboost fails because of the unsupported architectures too. I tried overriding the cuda architectures for catboost but failed, they're hard-coded in more than one place. I guess we'll have to force it to use `cudaPackages_11` directly for now

Tracking override-ability in https://github.com/catboost/catboost/issues/2540
