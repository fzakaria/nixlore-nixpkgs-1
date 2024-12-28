From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 14:28:55 +0000
Message-ID: <368656.rc1898914187@nixpkgs.nixlore.dev>
In-Reply-To: <368656.r2524714062@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.r2524714062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898914187
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/04 build_failure.yml b/.github/ISSUE_TEMPLATE/04 build_failure.yml
> @@ -0,0 +1,162 @@
> +name: "Build Failure"

```suggestion
name: "Build failure"
```
The [current capitalization strategy](https://github.com/NixOS/nixpkgs/issues/new/choose) is easier to read since the first word carries more weight. Should the same strategy be used for this PR?
