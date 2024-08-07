From: "hngt" <hngt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: miniwebproxy
Date: Wed, 07 Aug 2024 20:34:02 +0000
Message-ID: <333077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333077
X-GitHub-Login: hngt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Intercepts CONNECT (https) requests.

Parses HTML responses and rewrites a simplified light weight version.

Rewrite rules are written in lua using standard CSS selectors.

Rewrite engine handles some common special cases like github and twitter embeds.

Filter rules loaded on the fly for easy reconfiguration.

Refer to manual.txt for more.

The program creates its own certificate so would be handy if location of it would be somehow notified.

**Metadata**

* homepage URL:https://humungus.tedunangst.com/r/miniwebproxy
* source URL:https://humungus.tedunangst.com/r/miniwebproxy
* license: Public Domain
* platforms: Linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333077
