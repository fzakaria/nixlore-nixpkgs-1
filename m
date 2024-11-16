From: "TheGiraffe3" <TheGiraffe3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Sat, 16 Nov 2024 11:38:00 +0000
Message-ID: <356023.rc1844961584@nixpkgs.nixlore.dev>
In-Reply-To: <356023.patch.fbbe972898fc@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev> <356023.patch.fbbe972898fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1844961584
X-GitHub-Login: TheGiraffe3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -0,0 +1,53 @@
> +name: Eval
> +
> +on: pull_request_target

Nobody important here, but what about `push` as well?
