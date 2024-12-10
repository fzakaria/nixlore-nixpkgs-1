From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.elevenlabs: fix meta.changelog
Date: Tue, 10 Dec 2024 18:41:19 +0000
Message-ID: <362692.c2532592823@nixpkgs.nixlore.dev>
In-Reply-To: <362692@nixpkgs.nixlore.dev>
References: <362692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362692#issuecomment-2532592823
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to merge this PR because depending on `tag` is no worse nor no better than depending on `rev`, and only exposing `rev` means that those who _do_ depend on it are likely to have to post-process it back in an awkward way.

I agree with @Atemu that making the meta depend on the src is bad and wrong and shouldn't be done (and where done, should be undone.) The fact remains that *today* a great many packages have this linkage.

We should have this discussion on some other issue than this PR. It seems quite related to the `pname` / `version` discussion that happens in many issues.
