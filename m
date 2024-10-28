From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: 1.23.0 -> 1.24.0
Date: Mon, 28 Oct 2024 11:44:20 +0000
Message-ID: <351427.c2441355203@nixpkgs.nixlore.dev>
In-Reply-To: <351427@nixpkgs.nixlore.dev>
References: <351427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351427#issuecomment-2441355203
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flagging as security related, it fixes CVE-2024-8946 and CVE-2024-8948. It looks like we need to backport the fixes to stable.
