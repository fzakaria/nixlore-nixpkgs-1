From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_ham: init
Date: Sun, 22 Jun 2025 12:23:47 +0000
Message-ID: <389291.c2994162649@nixpkgs.nixlore.dev>
In-Reply-To: <389291@nixpkgs.nixlore.dev>
References: <389291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389291#issuecomment-2994162649
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's pretty important to have code or processes that automatically block mistakes like this from happening, and when that fails you are supposed to introduce something that fixes that

This is already being taken care of in #418960, but we can't automate everything. We will always be relying on the wisdom and discretion of committers to some extent.  Improvement will require both better automation and gradually raising the standards we hold committers to.  Both of these things have been happening in parallel in Nixpkgs, as they must, over many years.
