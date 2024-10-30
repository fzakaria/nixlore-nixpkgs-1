From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nvidia_updates_need_backported_due_to_CVE=E2=80=912024?= =?utf-8?q?=E2=80=910126?=
Date: Wed, 30 Oct 2024 21:08:04 +0000
Message-ID: <352445.c2448385203@nixpkgs.nixlore.dev>
In-Reply-To: <352445@nixpkgs.nixlore.dev>
References: <352445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352445#issuecomment-2448385203
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No hardware support should be dropped, ideally. But as the 535 versions seems to have received a bump as well, are we good?

I was more referring that if you switch the nvidia driver on a running system, it breaks all the userspace nvidia libraries due to version mismatches. Updating drivers within the same major revision shouldn't drop hardware support.

Didn't realize we had the legacy 535 driver available, so that needs to be updated on master as well.
