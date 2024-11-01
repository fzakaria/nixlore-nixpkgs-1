From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-fiddle: 0.32.6 -> 0.36.4, fix build and refactor
Date: Fri, 01 Nov 2024 11:23:14 +0000
Message-ID: <338158.r2409904534@nixpkgs.nixlore.dev>
In-Reply-To: <338158@nixpkgs.nixlore.dev>
References: <338158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338158#pullrequestreview-2409904534
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails
```
Running phase: configurePhase
no configure script, doing nothing
/build/source/electron-dist /build/source
/build/source
substitute(): ERROR: file 'node_modules/@electron/packager/dist/packager.js' does not exist
```
