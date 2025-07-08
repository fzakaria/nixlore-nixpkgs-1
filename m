From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/labels: init from workflows/labels
Date: Tue, 08 Jul 2025 12:15:08 +0000
Message-ID: <423304.rc2192348190@nixpkgs.nixlore.dev>
In-Reply-To: <423304.patch.89ee8975ab70@nixpkgs.nixlore.dev>
References: <423304@nixpkgs.nixlore.dev> <423304.patch.89ee8975ab70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423304#discussion_r2192348190
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/labels/.editorconfig b/ci/labels/.editorconfig
> @@ -0,0 +1,3 @@
> +[*.cjs]

Should this editorconfig also cover `.js` (run.js), `.json`, etc? Or is that covered by editorconfig files in a parent directory?
