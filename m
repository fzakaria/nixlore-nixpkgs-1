From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: enable SASL GSSAPI support
Date: Fri, 25 Jul 2025 09:25:22 +0000
Message-ID: <424300.c3117055476@nixpkgs.nixlore.dev>
In-Reply-To: <424300@nixpkgs.nixlore.dev>
References: <424300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424300#issuecomment-3117055476
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR will also fix the regression at #425304 by papering over an [inconsistency between the `mklove` and `cmake` build systems](https://github.com/confluentinc/librdkafka/issues/5143), and close #425308, which is my duplicate PR.

Put `fixes #425304` and `closes #425308` in the PR description, so they'll close on merge
