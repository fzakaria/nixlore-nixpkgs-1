From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Thu, 30 Oct 2025 14:50:46 +0000
Message-ID: <348202.c3468419035@nixpkgs.nixlore.dev>
In-Reply-To: <348202@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#issuecomment-3468419035
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim `opentelemetry-cpp` builds on Darwin simply by changing the `meta.platforms`. See PR #456996.

FYI, you can get free (?) Darwin build resources using [Defelo's nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha).
