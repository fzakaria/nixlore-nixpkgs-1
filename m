From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] process-cpp: 3.0.1-unstable-2024-03-14 -> 3.0.2
Date: Mon, 19 Aug 2024 13:59:54 +0000
Message-ID: <335777.c2296652739@nixpkgs.nixlore.dev>
In-Reply-To: <335777@nixpkgs.nixlore.dev>
References: <335777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335777#issuecomment-2296652739
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 335777` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built:

- dbus-cpp
- dbus-cpp.dev
- dbus-cpp.doc
- dbus-cpp.examples
- lomiri.biometryd
- lomiri.biometryd.dev
- lomiri.lomiri
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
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

@ofborg build nixosTests.lomiri nixosTests.lomiri-filemanager-app nixosTests.lomiri-system-settings
