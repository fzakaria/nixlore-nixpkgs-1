From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: procmail aarch64 cross build failure.
Date: Tue, 23 Apr 2024 04:33:04 +0000
Message-ID: <306096.c2071389062@nixpkgs.nixlore.dev>
In-Reply-To: <306096@nixpkgs.nixlore.dev>
References: <306096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306096#issuecomment-2071389062
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a policy for what it means for a cross build to be successful, given that `binfmt` is a source of impurity for cross builds? Presumably with no emulated systems?
