From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.segno: 1.6.1 -> 1.6.6
Date: Mon, 24 Mar 2025 07:19:05 +0000
Message-ID: <392068.c2747112156@nixpkgs.nixlore.dev>
In-Reply-To: <392068@nixpkgs.nixlore.dev>
References: <392068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392068#issuecomment-2747112156
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First run of `python313Packages.aiounifi` failed with `FAILED tests/test_controller.py::test_websocket - OSError: [Errno 48] Address already in use` due to port 8443 being already used during parallel test runs. Not great, but also very unlikely to be related to this `segno` upgrade. Second run passed without trouble
