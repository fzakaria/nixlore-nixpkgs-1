From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: pyopenssl >= 24.3.0 not supported
Date: Fri, 02 May 2025 21:46:54 +0000
Message-ID: <379291.c2848173239@nixpkgs.nixlore.dev>
In-Reply-To: <379291@nixpkgs.nixlore.dev>
References: <379291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379291#issuecomment-2848173239
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some components also vendor `pyOpenSSL` 24.2, which still has the old API. The problem is the `python.withPackages` in `google-cloud-sdk` which brings in a newer `pyOpenSSL`.
