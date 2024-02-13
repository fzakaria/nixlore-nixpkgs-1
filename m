From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.google-auth: 2.21.0 -> 2.27.0
Date: Tue, 13 Feb 2024 21:38:23 +0000
Message-ID: <288101.c1942654543@nixpkgs.nixlore.dev>
In-Reply-To: <288101@nixpkgs.nixlore.dev>
References: <288101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288101#issuecomment-1942654543
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cool, still should be optionally added to the `propagatedBuildInputs`. Otherwise the tool won't work. Right now it is optionally added to the `nativeCheckInputs`

Feel free to create a top-level attribute for the tool which does so.
