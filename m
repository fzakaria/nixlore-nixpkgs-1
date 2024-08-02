From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymist: 0.11.16 -> 0.11.18
Date: Fri, 02 Aug 2024 13:15:01 +0000
Message-ID: <331689.c2265383742@nixpkgs.nixlore.dev>
In-Reply-To: <331689@nixpkgs.nixlore.dev>
References: <331689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331689#issuecomment-2265383742
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a cargo problem:
```
error: failed to select a version for the requirement `tinymist-assets = "^0.11.17"`
candidate versions found which didn't match: 0.11.17-rc1
location searched: directory source `/build/cargo-vendor-dir` (which is replacing registry `crates-io`)
required by package `tinymist v0.11.17 (/build/source/crates/tinymist)`
if you are looking for the prerelease package it needs to be specified explicitly
    tinymist-assets = { version = "0.11.17-rc1" }
perhaps a crate was updated and forgotten to be re-vendored?
As a reminder, you're using offline mode (--offline) which can sometimes cause surprising resolution failures, if this error is too confusing you may wish to retry without the offline flag.
```
