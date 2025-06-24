From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: add config.yml to explain why package requests were removed
Date: Tue, 24 Jun 2025 16:53:21 +0000
Message-ID: <419618.rc2164489215@nixpkgs.nixlore.dev>
In-Reply-To: <419618.rc2164483232@nixpkgs.nixlore.dev>
References: <419618@nixpkgs.nixlore.dev> <419618.rc2164483232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419618#discussion_r2164489215
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/config.yml b/.github/ISSUE_TEMPLATE/config.yml
> @@ -0,0 +1,22 @@
> +blank_issues_enabled: true

Blank issues should absolutely remain enabled. The forms are there to increase the quality of run-of-the-mill issues, like build failure reports. Experienced contributors should use blank issues to describe more complex improvements to Nixpkgs.
