From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkPythonEditablePackage: init
Date: Mon, 09 Sep 2024 01:34:57 +0000
Message-ID: <339228.c2336935794@nixpkgs.nixlore.dev>
In-Reply-To: <339228@nixpkgs.nixlore.dev>
References: <339228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339228#issuecomment-2336935794
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the primary concern the handling of `src`?
A hook-based interface looks good, but I agree that it could be confusing to the end user.
I'm leaning towards having a simple function since it's for external use.
