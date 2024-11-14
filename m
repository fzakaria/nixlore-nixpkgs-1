From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qubes-vmm-xen: init at 4.19.0-5, qubes-seabios: init at 4.0.2
Date: Thu, 14 Nov 2024 22:47:19 +0000
Message-ID: <341429.c2477561037@nixpkgs.nixlore.dev>
In-Reply-To: <341429@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429#issuecomment-2477561037
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stubdom also depends on some qubes packages, and I have found a nasty dependency loop here too.
