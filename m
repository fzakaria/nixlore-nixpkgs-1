From: "JackKelly-Bellroy" <JackKelly-Bellroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: enable SASL GSSAPI support
Date: Tue, 22 Jul 2025 01:54:34 +0000
Message-ID: <424300.r3040525799@nixpkgs.nixlore.dev>
In-Reply-To: <424300@nixpkgs.nixlore.dev>
References: <424300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424300#pullrequestreview-3040525799
X-GitHub-Login: JackKelly-Bellroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This PR will also fix the regression at #425304 by papering over an [inconsistency between the `mklove` and `cmake` build systems](https://github.com/confluentinc/librdkafka/issues/5143), and close https://github.com/NixOS/nixpkgs/pull/425308, which is my duplicate PR.

What can we do to get it over the line?

Reviewed-by: JackKelly-Bellroy <JackKelly-Bellroy@users.noreply.github.com>
