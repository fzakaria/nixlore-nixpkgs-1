From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust: support default_features in cargo manifest
Date: Wed, 18 Jun 2025 11:34:51 +0000
Message-ID: <417808.c2983829221@nixpkgs.nixlore.dev>
In-Reply-To: <417808@nixpkgs.nixlore.dev>
References: <417808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417808#issuecomment-2983829221
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this issue while trying to build a rust package (some transitive dependency used `default_features`), this patch fixed it.
