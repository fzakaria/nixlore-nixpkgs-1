From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.58 -> 2.4.59
Date: Thu, 04 Apr 2024 18:59:38 +0000
Message-ID: <301589.r1980896958@nixpkgs.nixlore.dev>
In-Reply-To: <301589@nixpkgs.nixlore.dev>
References: <301589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301589#pullrequestreview-1980896958
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason why you switch back to `pcre` from `pcre2`? Afaik pcre2 is fully supported in httpd
