From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: merge into single file
Date: Fri, 05 Jul 2024 21:38:08 +0000
Message-ID: <317845.c2211440833@nixpkgs.nixlore.dev>
In-Reply-To: <317845@nixpkgs.nixlore.dev>
References: <317845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317845#issuecomment-2211440833
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't thought of that. Do you think LDC is simpler to bootstrap from source than DMD?

I thought LDC would be easier due to it not using DMD's D backend. But yes I agree GDC would probably be the best option here.
