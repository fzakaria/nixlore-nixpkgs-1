From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add withLogTrace option
Date: Tue, 28 Nov 2023 02:01:10 +0000
Message-ID: <262952.c1828941350@nixpkgs.nixlore.dev>
In-Reply-To: <262952@nixpkgs.nixlore.dev>
References: <262952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262952#issuecomment-1828941350
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR should not be approved without an answer to this question. We don't need more systemd build options when cmdline will do.

It was implicitly answered here:  https://github.com/NixOS/nixpkgs/pull/262952/files#r1403135897

> This causes LOG_TRACE to be defined, which then definess log_trace* functions actually doing logging.
