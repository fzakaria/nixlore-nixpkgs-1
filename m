From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 2.0.9 -> 2.0.12
Date: Thu, 05 Jun 2025 09:30:41 +0000
Message-ID: <409742.c2943444430@nixpkgs.nixlore.dev>
In-Reply-To: <409742@nixpkgs.nixlore.dev>
References: <409742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409742#issuecomment-2943444430
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have had a quick look, but I don't know yet how to fix the test. I'm not sure when I will.

Thanks!
I bisected the failure to https://github.com/fwupd/fwupd/commit/8a0bff96a57ee002cbb3e21541a7cd8bd9711fda.
