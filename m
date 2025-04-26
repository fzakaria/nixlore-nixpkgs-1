From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: fix cross build
Date: Sat, 26 Apr 2025 18:13:48 +0000
Message-ID: <401554.c2832500042@nixpkgs.nixlore.dev>
In-Reply-To: <401554@nixpkgs.nixlore.dev>
References: <401554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401554#issuecomment-2832500042
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok! I got an strace, and indeed its not the hwloc.... Why that ever seemingly worked, i don't know! This being about throttling, it might also just have been differences in temperature and after opening the windows it is running cool enough? Either way, pain!
