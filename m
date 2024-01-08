From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Mon, 08 Jan 2024 11:45:37 +0000
Message-ID: <278498.c1880847385@nixpkgs.nixlore.dev>
In-Reply-To: <278498@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#issuecomment-1880847385
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 I've gone through some PRs and the issue you've mentioned, from what I see, they add the maven enforcer plugin to create a rule for versioning and make sure that the plugins/deps have pinned versioning. I've added the enforcer plugin, created the rule and made sure that my plugins/deps are versioned, but I'm still questioning about the determinism of the `<repositories>` section, it does not seem like it is, since it only contains `id` and `url`. Do you have any recommendations/insights on what could be applied? I couldn't find an example on other PRs. Also, is there anything else to patch concerning the non-determinism?
