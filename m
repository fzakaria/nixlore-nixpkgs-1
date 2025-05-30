From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Fri, 30 May 2025 18:28:16 +0000
Message-ID: <412068.rc2116410596@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2116313456@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2116313456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2116410596
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviews.yml b/.github/workflows/reviews.yml
> @@ -0,0 +1,26 @@
> +name: "Reviews"

You're right. I hadn't thought about how the name appears in the PR checklist!

I was suggesting more verbose names as an attempt at self-documenting code. If we don't want more verbose names, maybe we should have more verbose comments instead?
