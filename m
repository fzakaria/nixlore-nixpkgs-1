From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: update ciphers list
Date: Mon, 22 Apr 2024 13:07:32 +0000
Message-ID: <304888.r2014714120@nixpkgs.nixlore.dev>
In-Reply-To: <304888@nixpkgs.nixlore.dev>
References: <304888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304888#pullrequestreview-2014714120
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

For interest sake, I traced this recommendation:

* https://github.com/mozilla/ssl-config-generator/pull/204
* https://github.com/mozilla/server-side-tls/issues/285
* https://www.iana.org/assignments/tls-parameters/tls-parameters.xhtml#tls-parameters-4 "TLS_CHACHA20_POLY1305_SHA256"
* https://www.rfc-editor.org/rfc/rfc8446.html#section-9.1

Reviewed-by: tomfitzhenry <tomfitzhenry@users.noreply.github.com>
