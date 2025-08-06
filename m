From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-policy-agent: fix opa 1.6.0 build on darwin
Date: Wed, 06 Aug 2025 10:39:58 +0000
Message-ID: <423747.r3091943910@nixpkgs.nixlore.dev>
In-Reply-To: <423747@nixpkgs.nixlore.dev>
References: <423747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423747#pullrequestreview-3091943910
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah I was looking up in the file, very weird when the error was 

> ecr_test.go:43: ecrServer.getAuthorizationToken = ecr get authorization token HTTP request failed: Post "http://127.0.0.1:49312": dial tcp 127.0.0.1:49312: connect: operation not permitted

Might be something within the logic

Thanks for the fixes LGTM

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
