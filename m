From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/labels: init from workflows/labels
Date: Tue, 08 Jul 2025 12:12:02 +0000
Message-ID: <423304.rc2192341391@nixpkgs.nixlore.dev>
In-Reply-To: <423304.patch.89ee8975ab70@nixpkgs.nixlore.dev>
References: <423304@nixpkgs.nixlore.dev> <423304.patch.89ee8975ab70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423304#discussion_r2192341391
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/labels/package.json b/ci/labels/package.json
> @@ -0,0 +1,9 @@
> +{
> +  "private": true,
> +	"type": "module",

Looks like the formatting is messed up here 


```suggestion
  "type": "module",
```
