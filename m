From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{wg-quick,wireguard}: add AmneziaWG support
Date: Wed, 20 Nov 2024 07:21:36 +0000
Message-ID: <341663.c2487699689@nixpkgs.nixlore.dev>
In-Reply-To: <341663@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663#issuecomment-2487699689
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @averyanalex , is this still draft, or could it be merged?

Still a draft. I should add amneziawg-specified options. Maybe it worth it to create separate config options, not extending wg with type = amneziawg? Or keep it as is, but how to properly add conditional options, which exists only when type is amnezia?
