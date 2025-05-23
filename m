From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdt-client: init at 2.0.112
Date: Fri, 23 May 2025 16:03:10 +0000
Message-ID: <409140.rc2104905957@nixpkgs.nixlore.dev>
In-Reply-To: <409140@nixpkgs.nixlore.dev>
References: <409140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409140#discussion_r2104905957
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -27,6 +27,8 @@
> 
> +- Create the first release note entry in this section!
> +

This line is added in the second commit and removed in the fourth. Please make sure to remove it in the second commit already, so that it never shows up in any commit.
