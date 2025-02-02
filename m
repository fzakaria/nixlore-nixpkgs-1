From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: restructure in preparation for fixed-point argument support and `overridePythonAttrs` deprecation
Date: Sun, 02 Feb 2025 16:16:27 +0000
Message-ID: <375921.c2629457780@nixpkgs.nixlore.dev>
In-Reply-To: <375921@nixpkgs.nixlore.dev>
References: <375921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375921#issuecomment-2629457780
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Thank you for review and approval.

As this PR might not be an easy merge into staging (due to the reformatting here and the `__structuredAttrs` refactoring on staging), and that it conflicts with #376419. How about merging #376419 first and rebasing this one to make it easier for the staging people?
