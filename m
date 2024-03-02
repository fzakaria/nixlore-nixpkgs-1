From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Entire ente.io stack
Date: Sat, 02 Mar 2024 17:08:11 +0000
Message-ID: <292641.c1974853848@nixpkgs.nixlore.dev>
In-Reply-To: <292641@nixpkgs.nixlore.dev>
References: <292641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292641#issuecomment-1974853848
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Client is blocked by 
```
yarn.lock changed, you need to update the fetchYarnDeps hash
```
did some initial work here (mostly copy-pasted from micropad as a reference and because I have no idea how node/npm/yarn work)
https://github.com/surfaceflinger/nixpkgs/tree/ente-desktop-init

unfortunately I don't have much time today for this :/

---

We probably can't be lazy and just package prebuilt AppImage because AFAIK museum host is configured build-time.
