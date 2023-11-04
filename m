From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: delete opentracing
Date: Sat, 04 Nov 2023 19:10:30 +0000
Message-ID: <265032.c1793528473@nixpkgs.nixlore.dev>
In-Reply-To: <265032@nixpkgs.nixlore.dev>
References: <265032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265032#issuecomment-1793528473
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres It looks like it's only used in `nativeCheckInputs`. Perhaps we could disable those tests and leave a code comment pointing to that issue and this PR?
