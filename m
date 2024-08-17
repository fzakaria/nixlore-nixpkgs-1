From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [enhancement] New category for sourceProvenance: machineGenerated
Date: Sat, 17 Aug 2024 23:57:35 +0000
Message-ID: <335487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335487
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While building Dorion from sources #265771, a minified JS code is downloaded as an input source.

It is not a code written by a human being.
It is not meant to be readable by human beings (I had headaches trying to do it, believe me).

However it is not binary machine or bytecode either.

I suggest this new source type: `machineGenerated`.

Well, the name can be a bit misleading, given that bytecodes are machine-generated too. I am open to suggestions!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335487
