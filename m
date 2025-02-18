From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Tue, 18 Feb 2025 18:43:45 +0000
Message-ID: <383115.c2666594529@nixpkgs.nixlore.dev>
In-Reply-To: <383115@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#issuecomment-2666594529
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liff you're right! I somehow forgot about build dependencies 🤦🏻‍♂️ But here it is: https://scans.gradle.com/s/p6b4e4uxqpjhc/build-dependencies?dependencies=bcprov&expandAll&focusedDependency=WzAsMCw0NSxbMCwwLFswXV1d&focusedDependencyView=versions&toggled=W1swLDBdLFswLDBdXQ
So now the question is why does the presence of this dependency cause the build to fail when the dependency lock file is generated using the new way.
