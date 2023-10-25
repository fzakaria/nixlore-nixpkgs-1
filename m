From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add s3Bucket option
Date: Wed, 25 Oct 2023 13:51:37 +0000
Message-ID: <262806.r1697408598@nixpkgs.nixlore.dev>
In-Reply-To: <262806@nixpkgs.nixlore.dev>
References: <262806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262806#pullrequestreview-1697408598
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is AWS s3 exclusive, as `lego` does not expose a way to specify a custom s3 endpoint, right?
https://github.com/go-acme/lego/pull/1970/files

So we don't have a way to test this (which is fine).
