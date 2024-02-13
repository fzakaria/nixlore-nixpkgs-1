From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marcel: 0.22.2 -> 10.0.1
Date: Tue, 13 Feb 2024 19:31:25 +0000
Message-ID: <288585.c1942245526@nixpkgs.nixlore.dev>
In-Reply-To: <288585@nixpkgs.nixlore.dev>
References: <288585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288585#issuecomment-1942245526
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version numbering for marcel is non-monotonic as version 10.0.1 was released well before version 0.22.2. off the top of my head not sure how to tell the auto-updater to ignore version 10.0.1, perhaps a custom updater is required.

marking this as a draft, which will prevent future erroneous updates https://ryantm.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq
