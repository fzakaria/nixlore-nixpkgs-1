From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: init at 4.30.1
Date: Sun, 19 Jan 2025 20:23:47 +0000
Message-ID: <374461.c2601008648@nixpkgs.nixlore.dev>
In-Reply-To: <374461@nixpkgs.nixlore.dev>
References: <374461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374461#issuecomment-2601008648
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium thank you for the review. The only comment not addressed yet is about optional-dependencies. Just want to make sure I understand the change for the future: is optional-dependencies only for extras_require like dependencies, or can we also use it for a project like this one that doesn't want to use "proper" mechanisms for optionals? Let me know, happy to update once this is clarified.
