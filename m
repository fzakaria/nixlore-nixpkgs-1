From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: 0.11.6-unstable-2025-02-04 -> 0.11.7
Date: Thu, 10 Apr 2025 19:16:30 +0000
Message-ID: <396912.c2794920893@nixpkgs.nixlore.dev>
In-Reply-To: <396912@nixpkgs.nixlore.dev>
References: <396912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396912#issuecomment-2794920893
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are, however, breaking changes regarding configuration: https://github.com/stalwartlabs/mail-server/blob/v0.11.0/UPGRADING.md#upgrading-from-v010x-to-v0110 (some of these options are handled by the NixOS module tho)

That means that backporting is not allowed. IIUC only minor module bug fixes are allowed.
