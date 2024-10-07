From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OpenSSL-related fixes for staging-next (2024-10-02)
Date: Mon, 07 Oct 2024 13:10:01 +0000
Message-ID: <345998.c2396889069@nixpkgs.nixlore.dev>
In-Reply-To: <345998@nixpkgs.nixlore.dev>
References: <345998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345998#issuecomment-2396889069
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @maralorn I also used to have this preference, but Alyssa pointed out to me that if an unmerged pull request is force‐pushed (say, because of upstream review feedback), GitHub will sometimes garbage‐collect the old commit and break future Nixpkgs reproducibility.

I was aware of that problem. But I thought that can be fixed by modifying the URL to not mention the pull request. Do even the simple `/commit/` urls go dead?
