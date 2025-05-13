From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix PAM
Date: Tue, 13 May 2025 09:15:03 +0000
Message-ID: <365854.c2875673969@nixpkgs.nixlore.dev>
In-Reply-To: <365854@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854#issuecomment-2875673969
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does an empty pam config work? Like `security.pam.services.vmtoolsd = { };`, I've seen this working for many other services.

Im go to try if that work with empty pam.
