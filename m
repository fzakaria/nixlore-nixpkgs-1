From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: add config.yml to explain why package requests were removed
Date: Tue, 24 Jun 2025 16:49:45 +0000
Message-ID: <419618.rc2164483232@nixpkgs.nixlore.dev>
In-Reply-To: <419618.patch.6d09ce6cc990@nixpkgs.nixlore.dev>
References: <419618@nixpkgs.nixlore.dev> <419618.patch.6d09ce6cc990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419618#discussion_r2164483232
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/config.yml b/.github/ISSUE_TEMPLATE/config.yml
> @@ -0,0 +1,22 @@
> +blank_issues_enabled: true

While the issue forms *should* cover everything, I've experienced enough repositories where this flag has been turned off and I did somehow find an edge case they hadn't considered that I consider this to basically be mandatory (this is particularly true with issue forms as you can't overwrite the template without first submitting the issue).
