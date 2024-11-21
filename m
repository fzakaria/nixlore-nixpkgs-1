From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: avoid potential script injection attack
Date: Thu, 21 Nov 2024 05:22:22 +0000
Message-ID: <357753.c2490105521@nixpkgs.nixlore.dev>
In-Reply-To: <357753@nixpkgs.nixlore.dev>
References: <357753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357753#issuecomment-2490105521
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil I am seeing another CI fail (likely also related to high per chunk memory)?

https://github.com/NixOS/nixpkgs/actions/runs/11940805989/job/33284337358

Would reducing chunk size to 750 be sufficient?
