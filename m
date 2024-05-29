From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] process-cpp: Refactor & update
Date: Wed, 29 May 2024 12:35:27 +0000
Message-ID: <313759.c2137307938@nixpkgs.nixlore.dev>
In-Reply-To: <313759@nixpkgs.nixlore.dev>
References: <313759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313759#issuecomment-2137307938
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lomiri is unbroken on master now, so:

---

Result of `nixpkgs-review pr 313759` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages built:

- dbus-cpp
- dbus-cpp.dev
- dbus-cpp.doc
- dbus-cpp.examples
- lomiri.biometryd
- lomiri.biometryd.dev
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-security-privacy
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.trust-store
- lomiri.trust-store.bin
- lomiri.trust-store.dev
- lomiri.trust-store.doc
- net-cpp
- net-cpp.dev
- net-cpp.doc
- process-cpp
- process-cpp.dev

---

@onny Any objections?

@ofborg build nixosTests.lomiri
