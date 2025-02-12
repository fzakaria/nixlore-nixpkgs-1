From: "timoteuszelle" <timoteuszelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stack-client: init at 5.3.1
Date: Wed, 12 Feb 2025 22:34:26 +0000
Message-ID: <381572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381572
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Stack client, a command-line tool and GUI for TransIP's Stack cloud storage service.

Stack is a cloud storage service provided by TransIP (https://www.transip.nl/stack/), 
offering secure file storage and synchronization capabilities.

This PR adds the command-line client and GUI client that allows users to interact with Stack from their terminal.

- [x] Tested build on x86_64-linux
- [x] Package is fetchable and builds successfully
- [x] Added relevant meta attributes (description, homepage, license)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381572
base-commit: b8f26bc0c6110569099f702227e51591152434be
