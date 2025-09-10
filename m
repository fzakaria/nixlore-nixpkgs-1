From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: workerd
Date: Wed, 10 Sep 2025 00:50:54 +0000
Message-ID: <355460.c3272820880@nixpkgs.nixlore.dev>
In-Reply-To: <355460@nixpkgs.nixlore.dev>
References: <355460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355460#issuecomment-3272820880
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workerd [needs Bazel 8.3.1](https://github.com/cloudflare/workerd/blob/main/.bazelversion), so it depends on https://github.com/NixOS/nixpkgs/pull/400941

It also has [rather frequent releases](https://github.com/cloudflare/workerd/tags) which might pose a problem. They publish 4-5 releases per week, and 2 minutes after I wrote this comment a new release was published (!). It will definitely need automatic updates through nixpkgs-merge-bot if there's any hope of keeping it up to date at all.
