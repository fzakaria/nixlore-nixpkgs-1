From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2024.6.1 -> 2024.6.4
Date: Wed, 25 Sep 2024 16:17:28 +0000
Message-ID: <340543.c2374538370@nixpkgs.nixlore.dev>
In-Reply-To: <340543@nixpkgs.nixlore.dev>
References: <340543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340543#issuecomment-2374538370
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone removed the CI check for package integrity in upstream authentik, so the lockfiles are broken: https://github.com/goauthentik/authentik/pull/11509

Most likely the issue you were running into
