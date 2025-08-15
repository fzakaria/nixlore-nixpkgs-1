From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: add mount feature
Date: Fri, 15 Aug 2025 10:27:05 +0000
Message-ID: <364725.r3123555982@nixpkgs.nixlore.dev>
In-Reply-To: <364725@nixpkgs.nixlore.dev>
References: <364725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364725#pullrequestreview-3123555982
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some of changes look good but honestly:
 1. overriding would be better for users who want the features maybe creating an features arg that you can change with an `.override` 
 
 2. please use the `apple-sdk` package in nixpkgs.
