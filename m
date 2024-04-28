From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-04-22
Date: Sun, 28 Apr 2024 08:29:15 +0000
Message-ID: <306080.c2081390514@nixpkgs.nixlore.dev>
In-Reply-To: <306080@nixpkgs.nixlore.dev>
References: <306080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306080#issuecomment-2081390514
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/306080#issuecomment-2080449253

Adding `gobject-introspection` to its `nativeCheckInputs` seems to fix the build, I wonder if this can be related to https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-1987088766.
