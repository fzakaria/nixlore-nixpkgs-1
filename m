From: "felipeqq2" <felipeqq2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add default SASL mechanisms when using `cyrus-sasl-xoauth2`
Date: Sun, 28 Apr 2024 17:01:18 +0000
Message-ID: <304658.c2081556077@nixpkgs.nixlore.dev>
In-Reply-To: <304658@nixpkgs.nixlore.dev>
References: <304658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304658#issuecomment-2081556077
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure — the protocol _is_ obsolete, and enabling a third-party plugin (which hasn't been updated in years) by default, especially for handling authentication, may not be expected by users.
