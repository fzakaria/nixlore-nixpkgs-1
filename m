From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Use mkImageMediaOverride for filesystem attributes of various images"
Date: Tue, 29 Apr 2025 06:17:00 +0000
Message-ID: <402716.c2837601452@nixpkgs.nixlore.dev>
In-Reply-To: <402716@nixpkgs.nixlore.dev>
References: <402716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402716#issuecomment-2837601452
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this for now, as it's definitely not my intention to any deployments/generated images. :)

Happy to test and balance a bit more, getting priorities right here is tricky IMO and we might have to elaborate on semantics of filesystem definitions a bit more here. Maybe it needs a separate toggle, maybe just more docs. We'll see.
