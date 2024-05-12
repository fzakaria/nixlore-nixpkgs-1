From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: fix gcloud storage sign-url error due to missing pyopenssl dependency
Date: Sun, 12 May 2024 06:40:11 +0000
Message-ID: <301986.r2051300308@nixpkgs.nixlore.dev>
In-Reply-To: <301986@nixpkgs.nixlore.dev>
References: <301986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301986#pullrequestreview-2051300308
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and confirmed this fixes the pyOpenSSL error with sign-url.

Reviewed-by: marcusramberg <marcusramberg@users.noreply.github.com>
