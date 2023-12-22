From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.8.3 -> 3.8.4
Date: Fri, 22 Dec 2023 20:34:16 +0000
Message-ID: <276104.c1868052100@nixpkgs.nixlore.dev>
In-Reply-To: <276104@nixpkgs.nixlore.dev>
References: <276104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276104#issuecomment-1868052100
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By default, SMTP smuggling attack protection is disabled.

Yes, as the [release notes](https://www.postfix.org/announcements/postfix-3.8.4.html) state, one has to explicit enable the `smtpd_forbid_bare_newline` feature.
