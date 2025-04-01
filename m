From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Tue, 01 Apr 2025 13:20:24 +0000
Message-ID: <366922.c2769340889@nixpkgs.nixlore.dev>
In-Reply-To: <366922@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#issuecomment-2769340889
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the issue with the aarch64 cross compiler is addressed, this build failure is now directly halting other progress on ucrtAarch64 cross package builds. Any chance we can get it merged?
