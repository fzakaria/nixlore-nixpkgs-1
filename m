From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update s390x-unknown-linux-gnu bootstrap-files
Date: Mon, 19 Aug 2024 13:45:44 +0000
Message-ID: <334334.c2296619757@nixpkgs.nixlore.dev>
In-Reply-To: <334334@nixpkgs.nixlore.dev>
References: <334334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334334#issuecomment-2296619757
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I asked around and the current consensus is that whoever has uploads permission can upload, so that is for example everyone in the infra team. To improve the security story a bit, I also enabled cloudtrail logging on this s3 bucket: https://github.com/NixOS/infra/pull/467
This way we can see who uploaded what to the bucket.
