From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.131.6 -> 0.132.2
Date: Mon, 22 Apr 2024 21:29:04 +0000
Message-ID: <306108.c2070983752@nixpkgs.nixlore.dev>
In-Reply-To: <306108@nixpkgs.nixlore.dev>
References: <306108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306108#issuecomment-2070983752
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine, but I get a bunch of (apparently non-critical) errors **during the build process**:
```
[2024-04-22T21:28:03Z ERROR util] crates/gpui/src/elements/svg.rs:81: get called on empty asset provider with "icons/bell.svg"
```
