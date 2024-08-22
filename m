From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libafs.ko module fails to load on AARCH64 with 'unsupported RELA relocation: 311'
Date: Thu, 22 Aug 2024 00:41:30 +0000
Message-ID: <284501.c2303355121@nixpkgs.nixlore.dev>
In-Reply-To: <284501@nixpkgs.nixlore.dev>
References: <284501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284501#issuecomment-2303355121
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed this issue had already been addressed in Nixpkgs by commit a6ccb54ac291b98dc00e96cef989c88fd38e3340, which introduced the upstream patch [15728](https://gerrit.openafs.org/15728) into our build process.

Closing this issue as solved.
