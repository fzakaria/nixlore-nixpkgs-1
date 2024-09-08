From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.docarray: init at 0.40.0
Date: Sun, 08 Sep 2024 13:56:37 +0000
Message-ID: <296615.c2336696108@nixpkgs.nixlore.dev>
In-Reply-To: <296615@nixpkgs.nixlore.dev>
References: <296615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296615#issuecomment-2336696108
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned above, DocArray tests fail because test (collection and run) require `pyepsilla` which is not packaged in `nixpkgs` yet.

I added `pypesilla` as separated commit but it depends on #338831 and on the latest version of `posthog` (which should be auto-updated soon).
