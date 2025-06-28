From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pretix: 2025.5.0 -> 2025.6.0
Date: Sat, 28 Jun 2025 01:25:25 +0000
Message-ID: <420653.c3014801804@nixpkgs.nixlore.dev>
In-Reply-To: <420653@nixpkgs.nixlore.dev>
References: <420653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420653#issuecomment-3014801804
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rissson @jvanbruegge  The authentik-website builds fails on aarch64-linux. It does so already on master, so I won't block on this, but please take care to look at this issue.

```
[ERROR] Error: To enable Docusaurus Faster options, your site must add the @docusaurus/faster package as a dependency.
    at ensureFaster (/build/source/website/node_modules/@docusaurus/bundler/lib/importFaster.js:26:15)
    at async importRspack (/build/source/website/node_modules/@docusaurus/bundler/lib/importFaster.js:30:20)
    ... 5 lines matching cause stack trace ...
    at async file:///build/source/website/node_modules/@docusaurus/core/bin/docusaurus.mjs:44:3 {
  [cause]: Error: Cannot find module '@rspack/binding-linux-arm64-gnu'
```
