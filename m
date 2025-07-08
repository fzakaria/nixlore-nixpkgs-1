From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/labels: init from workflows/labels
Date: Tue, 08 Jul 2025 15:00:17 +0000
Message-ID: <423304.rc2192764157@nixpkgs.nixlore.dev>
In-Reply-To: <423304.rc2192348190@nixpkgs.nixlore.dev>
References: <423304@nixpkgs.nixlore.dev> <423304.rc2192348190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423304#discussion_r2192764157
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/labels/.editorconfig b/ci/labels/.editorconfig
> @@ -0,0 +1,3 @@
> +[*.cjs]

Yeah, those are already covered by the top-level file (eventually). I'm waiting before moving `.cjs` to the top-level file, because we also have a `ci/.editorconfig` file which covers `.js` - but a change to move that part to the top-level file is on its way through staging. Added a comment to clarify.
